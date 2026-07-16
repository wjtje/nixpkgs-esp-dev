# Versions based on
# https://dl.espressif.com/dl/esp-idf/espidf.constraints.v5.5.txt
# on 2025-07-18.
#
# Versions found by running this script:
# ./pkgs/esp-idf/update-python-packages.sh v6.0.1
{
  fetchPypi,
  fetchurl,
  pythonPackages,
}:
with pythonPackages;
rec {
  idf-component-manager = buildPythonPackage rec {
    pname = "idf-component-manager";
    version = "3.1.0";
    pyproject = true;

    src = fetchPypi {
      inherit version;
      pname = "idf_component_manager";
      sha256 = "sha256-phOd5ROQOlBjSex2xGL5bf4p2tddqSpKTvE7/3e9KAs=";
    };

    build-system = [
      setuptools
    ];
    doCheck = false;

    propagatedBuildInputs = [
      psutil
      rich
      rich-click
      esp-pylib
      pyparsing
      ruamel-yaml
      requests
      requests-file
      requests-toolbelt
      jsonref
      pydantic
      pydantic-core
      pydantic-settings
      pathvalidate
      truststore
    ]
    ++ cachecontrol.optional-dependencies.filecache;

    meta = {
      homepage = "https://github.com/espressif/idf-component-manager";
    };
  };

  esp-coredump = buildPythonPackage rec {
    pname = "esp-coredump";
    version = "1.16.0";
    pyproject = true;

    src = fetchPypi {
      inherit version;
      pname = "esp_coredump";
      sha256 = "sha256-1Jog+q8+sXh4/7NRtYHrfjLUeTPU0KFIkAxck2HoNUs=";
    };

    build-system = [
      setuptools
    ];

    doCheck = false;

    propagatedBuildInputs = [
      construct
      pygdbmi
      esptool
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-coredump";
    };
  };

  esptool = buildPythonPackage rec {
    pname = "esptool";
    version = "5.3.1";
    pyproject = true;

    build-system = [
      setuptools
    ];

    src = fetchPypi {
      inherit pname version;
      sha256 = "sha256-EleB825qLQjEhFJKRfNAaUZ1Note7q2dDLIbIDSpHZg=";
    };

    doCheck = false;

    propagatedBuildInputs = [
      intelhex
      bitstring
      cryptography
      pyserial
      reedsolo
      pyyaml
      rich-click
      click
    ];

    # Replaces esptool.py import with .esptool.py-wrapped
    postInstall = ''
      sed -i "2s|^|\n\
      #fix import esptool patch\n\
      import importlib.util\n\
      import importlib.machinery\n\
      esptool_loader = importlib.machinery.SourceFileLoader(\"esptool\", \"$out/bin/.esptool.py-wrapped\")\n\
      esptool_spec = importlib.util.spec_from_loader(\"esptool\", esptool_loader)\n\
      esptool_module = importlib.util.module_from_spec(esptool_spec)\n\
      esptool_spec.loader.exec_module(esptool_module)\n\
      sys.modules[\"esptool\"] = esptool_module\n\
      #end of fix import esptool patch\n|" $out/bin/esp_rfc2217_server.py
    '';

    meta = {
      homepage = "https://github.com/espressif/esptool";
    };
  };

  esp-idf-kconfig = buildPythonPackage rec {
    pname = "esp-idf-kconfig";
    version = "3.11.1";
    pyproject = true;

    build-system = [
      setuptools
    ];

    src = fetchPypi {
      inherit version;
      pname = "esp_idf_kconfig";
      sha256 = "sha256-AYLN+ZSTSbRdLeDwhWtxtkq9I0S1E6JBq7KcFHyV7BA=";
    };

    doCheck = false;

    propagatedBuildInputs = [
      rich
      pyparsing
      textual
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-idf-kconfig";
    };
  };

  esp-idf-monitor = buildPythonPackage rec {
    pname = "esp-idf-monitor";
    version = "1.9.0";
    pyproject = true;

    src = fetchPypi {
      inherit version;
      pname = "esp_idf_monitor";
      sha256 = "sha256-DDjaDD04PUtjBYY7jfjqbgkwOtWm1bqSznGzHxz3AM4=";
    };

    build-system = [
      setuptools
    ];

    doCheck = false;

    propagatedBuildInputs = [
      pyserial
      esp-coredump
      pyelftools
      esp-idf-panic-decoder
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-idf-monitor";
    };
  };

  esp-idf-size = buildPythonPackage rec {
    pname = "esp-idf-size";
    version = "2.2.1";
    pyproject = true;

    build-system = [
      setuptools
    ];

    src = fetchPypi {
      inherit version;
      pname = "esp_idf_size";
      sha256 = "sha256-6j9qAY21/xZ9AL5jSMoJaZPytXKH/P+GLuvRmNEjWnY=";
    };

    doCheck = false;

    propagatedBuildInputs = [
      rich
      pyyaml
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-idf-size";
    };
  };

  esp-idf-nvs-partition-gen = buildPythonPackage rec {
    pname = "esp-idf-nvs-partition-gen";
    version = "0.2.0";
    pyproject = true;

    src = fetchPypi {
      inherit version;
      pname = "esp_idf_nvs_partition_gen";
      hash = "sha256-0fI86YdsBGnlB7NJkAEmbQ0XU4FYFRomEsxwuAcG3OA=";
    };

    build-system = [
      setuptools
    ];

    dependencies = [
      cryptography
    ];

    pythonImportsCheck = [ "esp_idf_nvs_partition_gen" ];

    meta = {
      homepage = "https://pypi.org/project/esp-idf-nvs-partition-gen/";
    };
  };

  pyclang = buildPythonPackage rec {
    pname = "pyclang";
    version = "0.7.0";
    pyproject = true;

    src = fetchPypi {
      inherit pname version;
      sha256 = "sha256-s9SHh7tnSJFk0G7wNDMo1lGDG0Xw62fg/skiHvompfU=";
    };

    doCheck = false;

    build-system = [
      setuptools
    ];

    dependencies = [
      cryptography
      rich
      esp-pylib
    ];

    meta = {
      homepage = "https://pypi.org/project/pyclang/";
    };
  };

  freertos_gdb = buildPythonPackage rec {
    pname = "freertos-gdb";
    version = "1.0.4";
    pyproject = true;

    build-system = [
      setuptools
    ];

    src = fetchPypi {
      inherit pname version;
      sha256 = "sha256-lH/dlTX2PuZ89rX5zzpedHkqHvdVy+h6BzJ8rVFmkb8=";
    };

    doCheck = false;

    meta = {
      homepage = "https://github.com/espressif/freertos-gdb";
    };
  };

  esp-idf-panic-decoder = buildPythonPackage rec {
    pname = "esp-idf-panic-decoder";
    version = "1.5.0";
    pyproject = true;

    build-system = [
      setuptools
    ];

    src = fetchPypi {
      inherit version;
      pname = "esp_idf_panic_decoder";
      sha256 = "sha256-ewk/ehul/f135CqWBIe1pDP2Dc2r84zJgXbykfw6iPs=";
    };

    doCheck = false;

    propagatedBuildInputs = [
      pyelftools
      pyparsing
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-idf-panic-decoder";
    };
  };

  esp-idf-diag = buildPythonPackage {
    pname = "esp-idf-diag";
    version = "0.2.0";
    pyproject = true;

    src = fetchurl {
      url = "https://github.com/espressif/esp-idf-diag/archive/refs/tags/v0.2.0.tar.gz";
      sha256 = "sha256-YEwLBYOveUl1xmZeZScXzY98PLCEWGgomt3t1WjJPJQ=";
    };

    build-system = [
      setuptools
    ];

    doCheck = false;

    propagatedBuildInputs = [
      pyyaml
      rich
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-idf-diag";
      description = "Diagnostic tool for ESP-IDF";
    };
  };

  esp-debug-backend = buildPythonPackage rec {
    pname = "esp-debug-backend";
    version = "1.0.3";

    format = "pyproject";

    src = fetchPypi {
      inherit version;
      pname = "esp-debug-backend";
      sha256 = "sha256-HqeQKR6l3yBkK7ABHNpE26lpL8Uwroc6hxWNv4QzHgs=";
    };

    doCheck = false;

    dependencies = [
      pygdbmi
    ];

    propagatedBuildInputs = [
      pyelftools
      setuptools
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-debug-backend";
    };
  };

  esp-pylib = buildPythonPackage rec {
    pname = "esp-pylib";
    version = "1.1.2";

    format = "pyproject";

    src = fetchPypi {
      inherit version;
      pname = "esp_pylib";
      sha256 = "sha256-sl8kjrnpIm0JCzOCyL5dGIQ1kHjD6UwaMExkd6NKESM=";
    };

    doCheck = false;

    dependencies = [
      rich
    ];

    propagatedBuildInputs = [
      pyelftools
      setuptools
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-pylib";
    };
  };

  esp-idf-sbom = buildPythonPackage rec {
    pname = "esp-idf-sbom";
    version = "1.3.0";

    format = "pyproject";

    src = fetchPypi {
      inherit version;
      pname = "esp_idf_sbom";
      sha256 = "sha256-DlRwdeOupNYPCXcJ2kFXRR96ulG84dfPtStQw/IPhDQ=";
    };

    doCheck = false;

    dependencies = [
      pyyaml
      schema
      license-expression
      rich
      pyparsing
      esp-pylib
    ];

    propagatedBuildInputs = [
      pyelftools
      setuptools
    ];

    meta = {
      homepage = "https://github.com/espressif/esp-idf-sbom";
    };
  };

  idf-drivers-gdb = buildPythonPackage rec {
    pname = "idf-drivers-gdb";
    version = "0.1.1";

    format = "pyproject";

    src = fetchPypi {
      inherit version;
      pname = "idf_drivers_gdb";
      sha256 = "sha256-3Jct+5sQawuIO0G7+MPtnL7oqXNnx17uq3csVzyEVcA=";
    };

    doCheck = false;

    propagatedBuildInputs = [
      pyelftools
      setuptools
    ];

    meta = {
      homepage = "https://github.com/espressif/idf-drivers-gdb";
    };
  };
}
