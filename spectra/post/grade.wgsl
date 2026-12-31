override saturation: f32 = 1.12;
override contrast: f32 = 1.06;
override vignette: f32 = 0.18;

fn post(input: PostInput) -> vec4<f32> {
    let light = max(input.color.rgb, vec3<f32>(0.0));
    let over = max(light - vec3<f32>(1.0), vec3<f32>(0.0));
    var display = pow(min(light, vec3<f32>(1.0)), vec3<f32>(1.0 / 2.2));
    display = max((display - vec3<f32>(0.5)) * contrast + vec3<f32>(0.5), vec3<f32>(0.0));
    let grey = dot(display, frame.luminance);
    display = max(mix(vec3<f32>(grey), display, saturation), vec3<f32>(0.0));
    let tint = mix(vec3<f32>(0.96, 0.99, 1.04), vec3<f32>(1.04, 1.0, 0.96), clamp(grey, 0.0, 1.0));
    display *= mix(vec3<f32>(1.0), tint, 0.25);
    let aspect = vec2<f32>(frame.resolution.x / frame.resolution.y, 1.0);
    let edge = length((input.uv - vec2<f32>(0.5)) * aspect) / length(aspect * 0.5);
    display *= 1.0 - smoothstep(0.55, 1.15, edge) * vignette;
    let graded = pow(max(display, vec3<f32>(0.0)), vec3<f32>(2.2)) + over;
    return vec4<f32>(graded, 1.0);
}
