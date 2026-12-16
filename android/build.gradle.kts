allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
// Compatibilidade de plugins Flutter antigos (ex.: isar_flutter_libs 3.1.0+1) com o AGP 9:
// - garante compileSdk mínimo 36;
// - define o namespace obrigatório a partir do atributo `package` do AndroidManifest do próprio plugin,
//   sem alterar arquivos do cache do pub.
subprojects {
    afterEvaluate {
        if (plugins.hasPlugin("com.android.library")) {
            extensions.configure<com.android.build.gradle.LibraryExtension> {
                if ((compileSdk ?: 0) < 36) {
                    compileSdk = 36
                }
                if (namespace.isNullOrBlank()) {
                    val manifest = file("src/main/AndroidManifest.xml")
                    val manifestPackage =
                        if (manifest.exists()) {
                            Regex("""package\s*=\s*"([^"]+)"""")
                                .find(manifest.readText())
                                ?.groupValues
                                ?.get(1)
                        } else {
                            null
                        }
                    namespace = manifestPackage ?: project.group.toString()
                }
            }
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
