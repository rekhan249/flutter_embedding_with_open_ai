"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const supabase_js_2_54_0_1 = require("https://esm.sh/@supabase/supabase-js@2.54.0");
// Function to generate embeddings using AI21 Studio API
async function generateAI21Embeddings(text, apiKey) {
    try {
        // Replace with your actual API call to AI21
        const response = await fetch("https://api.ai21.com/v1/embeddings", {
            method: "POST",
            headers: {
                "Authorization": `Bearer ${apiKey}`,
                "Content-Type": "application/json",
            },
            body: JSON.stringify({
                text: text,
            }),
        });
        if (!response.ok) {
            const errorDetail = await response.json();
            throw new Error(`Error generating embeddings: ${errorDetail.detail}`);
        }
        const embeddings = await response.json();
        return embeddings;
    }
    catch (error) {
        if (error instanceof Error) {
            console.error(`Error embedding movie "${text}":`, error.message);
            if (error.message.includes("Not Found")) {
                console.error("Possible causes:");
                console.error("- Invalid movie title");
                console.error("- Incorrect API endpoint");
                console.error("- Missing permissions");
            }
            else if (error.message.includes("401")) {
                console.error("Authentication failed - check your API key");
            }
        }
        else {
            console.error("Unknown error occurred:", error);
        }
        // Return null or throw the error based on your use case
        return null;
    }
}
Deno.serve(async (req) => {
    const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
    const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
    const tmdbApiKey = Deno.env.get("TMDB_API_KEY") ?? "";
    const ai21ApiKey = Deno.env.get("AI21_API_KEY") ?? ""; // Using AI21 instead of OpenAI
    const supabase = (0, supabase_js_2_54_0_1.createClient)(supabaseUrl, serviceKey);
    // Get year from query params
    const year = new URLSearchParams(req.url.split("?")[1]).get("year");
    if (!year) {
        return new Response(JSON.stringify({ error: "Year is required" }), {
            status: 400,
        });
    }
    // TMDB search parameters
    const searchParams = new URLSearchParams();
    searchParams.set("sort_by", "popularity.desc");
    searchParams.set("page", "1");
    searchParams.set("language", "en-US");
    searchParams.set("primary_release_year", year);
    searchParams.set("include_adult", "false");
    searchParams.set("include_video", "false");
    searchParams.set("region", "US");
    searchParams.set("watch_region", "US");
    searchParams.set("with_original_language", "en");
    // Fetch movies from TMDB
    const tmdbResponse = await fetch(`https://api.themoviedb.org/3/discover/movie?${searchParams.toString()}`, {
        method: "GET",
        headers: {
            "Content-Type": "application/json",
            "Authorization": `Bearer ${tmdbApiKey}`,
        },
    });
    const tmdbJson = await tmdbResponse.json();
    if (!tmdbResponse.ok) {
        return new Response(JSON.stringify({ error: "Error retrieving data from TMDB API" }), { status: tmdbResponse.status });
    }
    const movies = tmdbJson.results;
    const moviesWithEmbeddings = [];
    // Generate embeddings for each movie overview using AI21
    for (const movie of movies) {
        try {
            const embedding = await generateAI21Embeddings(movie.title, ai21ApiKey);
            moviesWithEmbeddings.push({
                id: movie.id,
                title: movie.title,
                overview: movie.overview,
                release_date: movie.release_date,
                backdrop_path: movie.backdrop_path,
                embedding,
            });
        }
        catch (err) {
            console.error(`Error embedding movie "${movie.title}":`, err);
        }
    }
    // Store results in Supabase
    const { error } = await supabase.from("movies").upsert(moviesWithEmbeddings);
    if (error) {
        return new Response(JSON.stringify({
            error: `Error inserting data into Supabase: ${error.message}`,
        }), { status: 500 });
    }
    return new Response(JSON.stringify({ message: "Done!" }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
    });
});
// EyijRH6AfQiR6b6K
//# sourceMappingURL=index.js.map