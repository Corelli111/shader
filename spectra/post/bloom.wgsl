override bloom: f32 = 0.28;

fn bright(uv: vec2<f32>) -> vec3<f32> {
    let c = max(textureSampleLevel(previous, linear_sampler, uv, 0.0).rgb, vec3<f32>(0.0));
    let sky = select(1.0, 0.35, depth_at(uv) == 0.0);
    return c * smoothstep(0.75, 1.35, dot(c, frame.luminance)) * sky;
}

fn post(input: PostInput) -> vec4<f32> {
    if bloom <= 0.0 {
        return input.color;
    }
    let step = frame.resolution.y / 720.0 / frame.resolution;
    var sum = vec3<f32>(0.0);
    for (var i = 0; i < 8; i++) {
        let angle = f32(i) * 0.7853981634;
        let radius = select(2.0, 5.0, (i & 1) == 1);
        let offset = vec2<f32>(cos(angle), sin(angle)) * radius * step;
        sum += bright(input.uv + offset);
    }
    return vec4<f32>(input.color.rgb + sum * (bloom / 8.0), 1.0);
}
