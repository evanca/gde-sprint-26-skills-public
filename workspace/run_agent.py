"""Drive an Antigravity SDK agent that discovers this project's directory-based
skills (.agents/skills/) and activates them on demand.

Run:
    python -m pip install google-antigravity
    python run_agent.py "Add widget tests for the CartScreen."

Auth: set GOOGLE_CLOUD_PROJECT to use the Vertex AI backend (cloud-project /
enterprise auth via Application Default Credentials — run
`gcloud auth application-default login` first); otherwise set GEMINI_API_KEY.
"""

import asyncio
import os
import sys
from pathlib import Path

from google.antigravity import Agent, LocalAgentConfig

ROOT = Path(__file__).resolve().parent
SKILLS = ROOT / ".agents" / "skills"

DEFAULT_PROMPT = "Add widget tests for the CartScreen."


def _auth_kwargs() -> dict:
    project = os.environ.get("GOOGLE_CLOUD_PROJECT")
    if project:
        return {
            "vertex": True,
            "project": project,
            "location": os.environ.get("GOOGLE_CLOUD_LOCATION", "global"),
        }
    return {}


async def main() -> None:
    prompt = " ".join(sys.argv[1:]) or DEFAULT_PROMPT
    config = LocalAgentConfig(
        system_instructions=(
            "You are a Flutter engineer working in this repository. When a "
            "request matches an available skill, follow that skill's conventions "
            "exactly."
        ),
        # Pin the agent's file root to this project so test/ resolves here.
        workspaces=[str(ROOT)],
        # Search the project's directory-based skills; the agent discovers them
        # by their SKILL.md `description` and activates them on demand.
        skills_paths=[str(SKILLS)],
        **_auth_kwargs(),
    )
    print(f"  Skills path: {SKILLS}")
    async with Agent(config) as agent:
        response = await agent.chat(prompt)
        print(await response.text())


if __name__ == "__main__":
    asyncio.run(main())
