# gcp-terraform-learning


## Documentation
* [Cloud Storage](https://cloud.google.com/storage/docs/introduction)
* [BigQuery](https://cloud.google.com/bigquery/docs/introduction)
* [Cloud Run](https://cloud.google.com/functions/docs/concepts/overview)


## Prerequisites
- Linux distribution

##  Installation
###  Terraform

1. Create a ~/bin directory (if it doesn’t exist): 

    ```bash
    mkdir -p $HOME/bin
    echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
    source ~/.bashrc
    ```

2. Download Terraform

    ```bash
    TERRAFORM_VERSION="1.10.3"
    curl -O  https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip
    ```

 3. Unzip and move the binary to ~/bin

    ```bash
    unzip terraform_${TERRAFORM_VERSION}_linux_amd64.zip
    mv terraform $HOME/bin/
    ```   

 4. Verify the installation

    ```bash
    terraform -v
    ```   

### GCP Credentials

1. Export env variable: 

   ```bash
   export GOOGLE_APPLICATION_CREDENTIALS="key.json"
   ```

### Remote State

1. Open backend.tf file and change $NAME with your correct value:


## Practical exercise

1. Create a Storage Bucket named “helloworld”: Create a google_storage_bucket resource with the name "helloworld" and region "US". Observe what happens when you apply the configuration using Terraform.

2. Create a Storage Bucket named “helloworld-first-app-ucm-$name”: Create a google_storage_bucket with the following requirements:
    - The bucket name must be "helloworld-first-app-ucm-$name" where $name is a variable.
    - The bucket must be located in Madrid (europe-southwest1).
    - It should allow automatic deletion, even if the bucket contains data.

3. Create a BigQuery google_bigquery_dataset with the following requirements:
    - The dataset name should be "app_$name", where $name is a variable.
    - It must be created in Madrid (europe-southwest1).
    - It should include a label (tag) with key "owner" and the value set to your name.
    - How can we centralize the project_id and name information in one place as we have done with the name?

4. Using the dataset created in Exercise 3, create a BigQuery table with the following properties:
    - The table name must be "helloworld".
    - It should belong to the dataset named "app_${var.name}".
    - The table must have the following schema:
        - id: INT64
        - name: STRING
        - age: INT64

5. Change the Dataset Name to “helloworld-$name” and apply changes. What happens?

6. Upload Python Code to a GCS Bucket: Using the bucket created in Exercise 2, upload a ZIP file named main.zip located at ../src/main.zip. The file should be stored inside the bucket under the path aux_files/main.zip.


7. Deploy a 2nd Gen Cloud Function: Create a 2nd Generation Cloud Function using the resource google_cloudfunctions2_function with the following requirements:
    - The function name should be "function-$name"
    - The function must be deployed in Madrid (europe-southwest1).
    - The source code should come from the ZIP file uploaded to the bucket in Exercise 2, specifically the object aux_files/main.zip.
    - Assume the ZIP contains a Python312 function and a main.py with an entry point called storage_to_bigquery.
    - Add these environmen variables:
        - BUCKET_NAME: name of the bucket created in the previous steps
        - DATASET_ID: dataset_id of the dataset created in the previous steps
        - TABLE_ID: table_id of the table created in the previous steps

8. Execute the function, request support

9. Query in BigQuery to View Data.

10. Destroy Everything
