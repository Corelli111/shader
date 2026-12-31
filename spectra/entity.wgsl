fn entity(input: EntityInput) -> Surface {
    let base = max(input.albedo.rgb * input.tint.rgb * input.shade, vec3<f32>(0.0));
    let gamma = vec3<f32>(1.0 / 2.2);
    let overlay = pow(max(input.overlay.rgb, vec3<f32>(0.0)), gamma);
    let flashed = pow(mix(pow(base, gamma), overlay, input.overlay.a), vec3<f32>(2.2));
    let light = min(input.lightmap + input.colored_light, vec3<f32>(1.0));
    let color = max(flashed * light, vec3<f32>(0.0));
    return Surface(vec4<f32>(color, input.albedo.a * input.tint.a));
}
