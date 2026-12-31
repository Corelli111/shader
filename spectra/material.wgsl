override material_glow: f32 = 0.35;

fn material(input: MaterialInput) -> Surface {
    let texel = max(input.albedo.rgb, vec3<f32>(0.0));
    let lit = texel * input.lit_tint;
    let brightest = max(texel.r, max(texel.g, texel.b));
    let brightness = 0.5 * (dot(texel, frame.luminance) + brightest);
    let source = smoothstep(0.15, 0.85, input.emission);
    let glow = source * smoothstep(0.35, 0.9, brightness) * material_glow;
    let color = max(lit + texel * glow * vec3<f32>(1.0, 0.82, 0.55), vec3<f32>(0.0));
    return Surface(vec4<f32>(color, input.albedo.a));
}
