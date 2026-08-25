from setuptools import setup, find_packages

setup(name="math_models",
      packages=find_packages(),
      extras_require={
          "dev": ["pytest",
                  "pytest-cov"],
      }
      )
