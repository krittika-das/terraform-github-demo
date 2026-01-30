terraform{
    cloud{
        organization="MY_TERRAFORM_CLOUD_ORG"

        workspaces{
            name="github-demo"
        }
    }

    required_providers{
        github=[
            source="integrations/github"
            version="~> 6.0"
        ]
    }
}

provider "github"{
    token = var.github_token
    owner = "krittika-das"
}

resource "github_repository" "tf_repo"
{
    name = "terraform-managed-repo"
    description = "managed using terraform"
    visibility = "public"
}