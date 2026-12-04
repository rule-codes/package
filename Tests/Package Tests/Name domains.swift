import Package

#if SOURCE_PACKAGE
    let source: Package.Name = "Same name"
#elseif SOURCE_PRODUCT
    let source: Package.Product.Name = "Same name"
#else
    let source: Package.Target.Name = "Same name"
#endif

#if DESTINATION_PACKAGE
    let destination: Package.Name = source
#elseif DESTINATION_PRODUCT
    let destination: Package.Product.Name = source
#else
    let destination: Package.Target.Name = source
#endif
