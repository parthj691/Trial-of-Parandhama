shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;
uniform float vignette_intensity = 0.4;
uniform float vignette_opacity = 0.5;
uniform float aberration_amount = 2.0;
uniform float grain_amount = 0.05;

// Function to generate random noise for grain
float noise(vec2 uv) {
    return fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
    vec2 uv = SCREEN_UV;
    
    // 1. Chromatic Aberration (Offsetting colors)
    float r = texture(SCREEN_TEXTURE, uv + vec2(SCREEN_PIXEL_SIZE.x * aberration_amount, 0.0)).r;
    float g = texture(SCREEN_TEXTURE, uv).g;
    float b = texture(SCREEN_TEXTURE, uv - vec2(SCREEN_PIXEL_SIZE.x * aberration_amount, 0.0)).b;
    vec3 color = vec3(r, g, b);
    
    // 2. Vignette (Darkening edges)
    float dist = distance(uv, vec2(0.5));
    color *= smoothstep(0.8, vignette_intensity * 0.2, dist * vignette_opacity);
    
    // 3. Film Grain (Adding "dirt")
    float n = (noise(uv * TIME) - 0.5) * grain_amount;
    color += n;
    
    COLOR = vec4(color, 1.0);
}