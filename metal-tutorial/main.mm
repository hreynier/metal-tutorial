//
//  main.cpp
//  metal-tutorial
//
//  Created by Harvey Reynier on 10/08/2025.
//

#include "mtl_engine.hpp"

int main() {

    MTLEngine engine;
    engine.init();
    engine.run();
    engine.cleanup();

    return 0;
}
