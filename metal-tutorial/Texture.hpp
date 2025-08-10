//
//  texture.h
//  metal-tutorial
//
//  Created by Harvey Reynier on 10/08/2025.
//

#pragma once
#include <Metal/Metal.hpp>
#include <stb/stb_image.h>

class Texture {
public:
    Texture(const char* filepath, MTL::Device* metalDevice);
    ~Texture();
    MTL::Texture* texture;
    int width, height, channels;
    
private:
    MTL::Device* device;
};
