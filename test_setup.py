#!/usr/bin/env python3
"""
Test script to verify Agentuity project setup
"""

import os
import sys
import importlib.util

def test_imports():
    """Test if all required modules can be imported"""
    print("🧪 Testing project imports...")
    
    # Test basic Python imports
    try:
        import asyncio
        print("✅ asyncio imported successfully")
    except ImportError as e:
        print(f"❌ Failed to import asyncio: {e}")
        return False
    
    try:
        import logging
        print("✅ logging imported successfully")
    except ImportError as e:
        print(f"❌ Failed to import logging: {e}")
        return False
    
    # Test our custom modules
    try:
        # Test director agent
        spec = importlib.util.spec_from_file_location("director", "agents/director.py")
        director_module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(director_module)
        print("✅ Director agent module loaded successfully")
    except Exception as e:
        print(f"❌ Failed to load director agent: {e}")
        return False
    
    try:
        # Test frontend expert agent
        spec = importlib.util.spec_from_file_location("frontend_expert", "agents/frontend_expert.py")
        frontend_module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(frontend_module)
        print("✅ Frontend expert agent module loaded successfully")
    except Exception as e:
        print(f"❌ Failed to load frontend expert agent: {e}")
        return False
    
    return True

def test_project_structure():
    """Test if project structure is correct"""
    print("\n📁 Testing project structure...")
    
    required_files = [
        "main.py",
        "agentuity.yaml",
        "requirements.txt",
        "Dockerfile",
        "deploy.sh",
        "README.md"
    ]
    
    required_dirs = [
        "agents"
    ]
    
    required_agent_files = [
        "agents/director.py",
        "agents/frontend_expert.py"
    ]
    
    all_good = True
    
    # Check required files
    for file_path in required_files:
        if os.path.exists(file_path):
            print(f"✅ {file_path} exists")
        else:
            print(f"❌ {file_path} missing")
            all_good = False
    
    # Check required directories
    for dir_path in required_dirs:
        if os.path.isdir(dir_path):
            print(f"✅ {dir_path}/ directory exists")
        else:
            print(f"❌ {dir_path}/ directory missing")
            all_good = False
    
    # Check required agent files
    for file_path in required_agent_files:
        if os.path.exists(file_path):
            print(f"✅ {file_path} exists")
        else:
            print(f"❌ {file_path} missing")
            all_good = False
    
    return all_good

def test_configuration():
    """Test if configuration files are valid"""
    print("\n⚙️  Testing configuration...")
    
    try:
        import yaml
        print("✅ PyYAML available for configuration parsing")
    except ImportError:
        print("⚠️  PyYAML not available - install with: pip install pyyaml")
    
    # Test agentuity.yaml
    if os.path.exists("agentuity.yaml"):
        try:
            with open("agentuity.yaml", 'r') as f:
                content = f.read()
                if "name:" in content and "agents:" in content:
                    print("✅ agentuity.yaml appears to be valid")
                else:
                    print("❌ agentuity.yaml appears to be invalid")
                    return False
        except Exception as e:
            print(f"❌ Error reading agentuity.yaml: {e}")
            return False
    else:
        print("❌ agentuity.yaml not found")
        return False
    
    return True

def main():
    """Main test function"""
    print("🚀 Agentuity Project Setup Test")
    print("=" * 40)
    
    # Test imports
    imports_ok = test_imports()
    
    # Test project structure
    structure_ok = test_project_structure()
    
    # Test configuration
    config_ok = test_configuration()
    
    print("\n" + "=" * 40)
    print("📊 Test Results Summary:")
    print(f"   Imports: {'✅ PASS' if imports_ok else '❌ FAIL'}")
    print(f"   Structure: {'✅ PASS' if structure_ok else '❌ FAIL'}")
    print(f"   Configuration: {'✅ PASS' if config_ok else '❌ FAIL'}")
    
    if all([imports_ok, structure_ok, config_ok]):
        print("\n🎉 All tests passed! Your project is ready for deployment.")
        print("\n📋 Next steps:")
        print("   1. Install Agentuity CLI: curl -fsS https://agentuity.sh | sh")
        print("   2. Authenticate: agentuity login")
        print("   3. Deploy: agentuity deploy")
        print("   4. Monitor: https://app.agentuity.com")
    else:
        print("\n⚠️  Some tests failed. Please fix the issues before deploying.")
        return 1
    
    return 0

if __name__ == "__main__":
    sys.exit(main())
