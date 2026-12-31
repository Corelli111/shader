override sky_glow: f32 = 0.35;
override sun_glow: f32 = 0.5;

fn sky(input: SkyInput) -> vec4<f32> {
    let d = normalize(input.direction);
    let toward_sun = max(dot(d, frame.sun_direction), 0.0);
    let overworld = select(0.0, 1.0, frame.dimension == 0);
    let day = smoothstep(-0.08, 0.12, frame.sun_direction.y) * overworld;
    let low_sun = 1.0 - smoothstep(0.0, 0.35, abs(frame.sun_direction.y));
    let horizon = 1.0 - smoothstep(0.0, 0.55, abs(d.y));
    let halo = pow(toward_sun, 8.0) * 0.45 + pow(toward_sun, 2.0) * horizon * 0.2;
    let warm = vec3<f32>(1.0, 0.24, 0.055) * halo * low_sun * day * sun_glow;
    let zenith = smoothstep(0.05, 0.9, d.y) * day * (1.0 - frame.rain * 0.65);
    let tint = mix(vec3<f32>(1.0), vec3<f32>(0.82, 0.92, 1.12), zenith * sky_glow);
    let night = (1.0 - day) * overworld * (1.0 - frame.rain * 0.5);
    let night_tint = mix(vec3<f32>(1.0), vec3<f32>(0.72, 0.82, 1.08), night * sky_glow * 0.35);
    let color = max(input.color.rgb * tint * night_tint + warm, vec3<f32>(0.0));
    return vec4<f32>(color, input.color.a);
}
