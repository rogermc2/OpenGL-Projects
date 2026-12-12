#version 410 core

layout(location = 0) in vec2 vertex_Position;
uniform vec2 uScale;
out vec2 TexCoord;

void main()
{
    gl_Position = vec4 (0.2 * uScale * vertex_Position + 0.5, 0.0, 1.0);
    // Map [-1.0, 1.0] screen positions directly to [0.0, 1.0] full image UVs
    TexCoord = vertex_Position * 0.5 + 0.5;
}

