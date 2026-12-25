import Package
import Testing

@Suite struct `Package.Module Tests` {
    @Test(arguments: [
        ("Time", "Time"),
        ("File System", "File_System"),
        ("Kernel.File", "Kernel_File"),
        ("Lens Macro (testable)", "Lens_Macro__testable_"),
        ("3D Systems", "_D_Systems"),
        ("3D Systems STL", "_D_Systems_STL"),
        ("12 a-b.c d", "_2_a_b_c_d"),
        ("9-7x", "__7x"),
        ("_D_Systems", "_D_Systems"),
    ])
    func `the module of a target is the name SwiftPM gives it`(target: Swift.String, module: Swift.String) {
        #expect(Package.Module(of: target).name == module)
    }
}
