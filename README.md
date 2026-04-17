# OneAI Enhanced with vLLM and Unsloth on OpenNebula - PoC

This Proof of Concept demonstrates the integration of vLLM and Unsloth, alongside PyTorch and the Hugging Face ecosystem, with OpenNebula's OneAI platform.  It aims to showcase the feasibility and benefits of running computationally intensive AI workloads, specifically model serving and fine-tuning, within OpenNebula.

**Key Components:**

*   **vLLM:** High-throughput and memory-efficient inference for LLMs.
*   **Unsloth:** A library for fine-tuning LLMs more efficiently and with lower memory footprint.
*   **PyTorch:** Deep learning framework.
*   **Hugging Face Transformers:**  Library for pre-trained models and tokenizers.
*   **OneAI (OpenNebula):** Provides the platform and infrastructure for deploying and managing the AI workloads.
*   **Terraform:** Used for Infrastructure as Code (IaC) to automate the provisioning of resources on OpenNebula.
*   **Pytest:** Used for unit testing the core logic of the application.

**Functionality:**

*   Automated provisioning of OpenNebula resources (VMs, Network) through Terraform.
*   Installation of required dependencies (vLLM, Unsloth, PyTorch, Transformers) on the provisioned VMs.
*   Example deployment of a pre-trained LLM using vLLM for inference.
*   Example demonstrating fine-tuning a smaller model using Unsloth on OpenNebula.
*   Basic health checks and monitoring.

**Prerequisites:**

*   OpenNebula environment with OneAI.  (Access credentials required in terraform.tfvars or environment variables.)
*   Terraform installed.
*   Python 3.8 or higher.
*   Required python packages are listed in `requirements.txt` which are installed using `pip install -r requirements.txt`.

**Usage:**

1.  **Initialize Terraform:**
    ```bash
    terraform init
    ```
2.  **Plan the infrastructure changes:**
    ```bash
    terraform plan
    ```
3.  **Apply the infrastructure changes:**
    ```bash
    terraform apply
    ```
    *Note: You may need to create a terraform.tfvars file containing OpenNebula access credentials.* 
4.  **(After Terraform creates the VM) Connect to the VM:**  (Details of connection will be in the output after `terraform apply`)
5.  **Run the Python scripts** (e.g. `src/main.py` to simulate model deployment and fine-tuning).  This is currently mocked, but would involve the actual vLLM/Unsloth setup.
6.  **Run the tests:**
    ```bash
    make test
    ```

**Note:** This is a simplified PoC. A production-ready implementation would require more robust error handling, security considerations, monitoring, and integration with existing OpenNebula management tools.
