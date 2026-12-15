from setuptools import setup, find_packages

setup(
    name='apiverve_costofliving',
    version='1.2.8',
    packages=find_packages(),
    include_package_data=True,
    install_requires=[
        'requests',
        'setuptools'
    ],
    description='Cost of Living is a cost of living API that returns price-level indices for US states and metropolitan areas, with the US average at 100, plus Census median rent. Paid plans add median home value, household income and rent-to-income, and compare two states or cities with salary equivalents for relocation decisions.',
    author='APIVerve',
    author_email='hello@apiverve.com',
    url='https://apiverve.com/marketplace/costliving?utm_source=pypi&utm_medium=referral&utm_content=homepage',
    classifiers=[
        'Programming Language :: Python :: 3',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)
