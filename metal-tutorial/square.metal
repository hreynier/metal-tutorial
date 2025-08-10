#include <metal_stdlib>
using namespace metal;

#include "VertexData.hpp"

struct VertexOut {
    // The [[position]] attribute of the member indicates that this value
    // is the clip space position of the vertex when this structure
    // is returned from the vertex function.
    float4 position [[position]];
    
    // Since this member does not have a special attribute, the rasteriser
    // interpolates this value with the values of the other triangle vertices
    // and then passes the interpolated value to the fragment shader for each fragment of
    // the triangle
    float2 textureCoordinate;
};

vertex VertexOut vertexShader(uint vertexID [[vertex_id]],
                              constant VertexData* vertexData) {
    VertexOut out;
    out.position = vertexData[vertexID].position;
    out.textureCoordinate = vertexData[vertexID].textureCoordinate;
    return out;
};

fragment float4 fragmentShader(VertexOut in [[stage_in]],
                               texture2d<float> colorTexture [[texture(0)]]) {
    constexpr sampler textureSampler (mag_filter::linear,
                                      min_filter::linear);
    // Sample texture to obtain color
    const float4 colorSample = colorTexture.sample(textureSampler, in.textureCoordinate);
    return colorSample;
    
}
