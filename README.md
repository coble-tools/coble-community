# Contribute your recipes!

If you have a recipe that you would like to contribute to the Coble project, please follow these guidelines:

## Naming and Structure
**Naming Convention:** Please use your institution for folder in a recognisable format then a project name eg "icr/sylver". You will then create a directory and cbl file like:
`icr/sylver/sylver.cbl`

**Publication or pre-print:** The recipes are intended for academic papers in publication or pre-print for reproducibility. Please ensure that your recipe is associated with a relevant publication or pre-print and include a README.md that has the following info:
- Full reference to the publication or pre-print
- DOI or URL link to the publication or pre-print
- Link to the methods section / code availability section of the publication or pre-print
- A brief description of the recipe and its purpose
- Instructions on how to use the recipe
- Any additional information about the recipe that may be useful for users

## Finding and downloading the images
Docker and Singularity images are built from the same recipe and published on GitHub: [COBLE Community Containers](https://github.com/orgs/coble-tools/packages?repo_name=coble-community).

Each recipe has its own packages, named in lower case after its folder and recipe, so for `icr/test`:

| Package | What it is |
|---|---|
| `coble-icr-test` | Docker, for Intel/AMD and ARM |
| `coble-icr-test-sif` | Singularity, for Intel/AMD, which is most clusters |
| `coble-icr-test-sif-arm64` | Singularity, for ARM clusters, where `uname -m` shows `aarch64` |

```bash
# Docker
docker pull ghcr.io/coble-tools/coble-icr-test:latest

# Singularity
singularity pull coble-icr-test.sif oras://ghcr.io/coble-tools/coble-icr-test-sif:latest
```

Every build is also tagged with its date, such as `2026-12-31`, and `latest` is the most recent one. Use the date in a publication, so that readers get the same image. The Docker tags ending in `-amd64` and `-arm64` are the two halves of the image and can be ignored.

GitHub shows a `docker pull` command on every package. For packages with `sif` in the name, use `singularity pull` as above instead.

Then run `validate.sh` inside the container to check it works.

Images published before 2027 are all in one package, [coble](https://github.com/coble-tools/coble/pkgs/container/coble), with the folder and recipe as the tag:
```bash
# Docker
docker pull ghcr.io/coble-tools/coble:papers-deseq2

# Singularity
singularity build coble-papers-deseq2.sif docker://ghcr.io/coble-tools/coble:papers-deseq2
```

## Validation
For local builds, a validate script is optional, but for a container the validation is required so that someone can run the container then simply run `validate.sh` to check success. It is up to you how meaningful and comprehensive the `validate.sh` file is, we will automatically only verify its existence. This file must go in a folder called `validate` next to the recipe and be named "validate.sh" and should be a bash script that performs some checks on the environment or runs some code. Please look at the examples already given in `papers` for guidance.

## Testing in conda
Before submitting your recipe, please test it in a conda environment to ensure that it works as expected. Test the recipe with the build command:
```bash
coble build --recipe icr/sylver/sylver.cbl --env icr-sylver-test --validate icr/sylver/validate/validate.sh --val-folder icr/sylver/validate
```
Three of the outputs from the test are required alongside the input recipe for the pull request:
```
icr/
└── sylver/
    ├── README.md
    ├── sylver.cbl
    ├── sylver_export.cbl
    ├── sylver_export_linux-64.cbl   (named after the platform you tested on)
    ├── sylver_summary.txt
    └── validate/
        └── validate.sh
```
 These provide the full picture of reproducibility with logs timings and errors and versions and channels.

## Submission guidelines

1. **Fork the Repository**: Start by forking the [coble-community](https://github.com/coble-tools/coble-community) repository to your own GitHub account.
2. **Create a New Branch**: Create a new branch for your recipe contribution.
3. **Test Your Recipe**: Before submitting, make sure to test your recipe to ensure it works as expected.
4. **Add Your files**: Add your recipe file and other files in the `icr/sylver/` directory. Ensure that your recipe follows the existing format and conventions.
5. **Ask for images**: Say in your pull request if you would like Docker and Singularity images. The maintainers start the build.
6. **Submit a Pull Request**: Once you are satisfied with your recipe, submit a pull request to the `coble-community` repository. Provide a clear description of your recipe and any relevant details.
7. **Review Process**: Your pull request will be reviewed by the maintainers. They may provide feedback or request changes before merging.
8. **Reproducibility achieved!**: Once your recipe is merged, celebrate your contribution to the COBLE community!
