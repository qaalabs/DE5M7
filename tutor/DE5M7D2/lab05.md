# Fine-Tune a Language Model for Chat Completion in the Azure AI Foundry

Logging in to the Microsoft Azure Portal
Introduction
The Microsoft Azure portal is a browser-based graphical user interface (GUI) to help you manage resources in Azure. Although there are other ways to manage resources in Azure, such as the application programming interface (API) and command line interface (CLI), the portal is the simplest place to start.

Instructions
1. Click the following button to access the lab’s cloud environment:

---

Fine-tune a language model for chat completion in the Azure AI Foundry
Introduction
When you want a language model to behave a certain way, you can use prompt engineering to define the desired behavior. When you want to improve the consistency of the desired behavior, you can opt to fine-tune a model, comparing it to your prompt engineering approach to evaluate which method best fits your needs.

In this lab step, you will fine-tune a language model with the Azure AI Foundry that you want to use for a custom chat application scenario. You'll compare the fine-tuned model with a base model to assess whether the fine-tuned model fits your needs better.

Imagine you work for a travel agency and you're developing a chat application to help people plan their vacations. The goal is to create a simple and inspiring chat that suggests destinations and activities. Since the chat isn't connected to any data sources, it should not provide specific recommendations for hotels, flights, or restaurants to ensure trust with your customers.  

## Instructions 

Review the AI hub and project in the Azure AI Foundry portal

You start by reviewing an Azure AI Foundry portal project within an Azure AI hub:

In a web browser, open https://ai.azure.com, opens in a new tab and sign in using your Azure credentials.

From the home page, view the projects pre-created for both base model and fine-tune model deployments.

## Fine-tune a gpt-4o-model

As fine-tuning a model takes some time to complete, you will start the fine-tuning job first. Before you can fine-tune a model, you need a dataset.

Download the training dataset, opens in a new tab at https://github.com/cloudacademy/azure-lab-artifacts/blob/master/travel-finetune-hotel.jsonl and save it as a JSONL file locally.

!!! note "Your device might default to saving the file as a .txt file."
    Select all files and remove the .txt suffix to ensure you're saving the file as JSONL.

In a web browser, open https://portal.azure.com/, opens in a new tab and sign in using azure credentials provided with the lab. 

Access the AISerRes**** and click on "Go to Azure AI Foundry portal" in a new tab. Navigate to the Fine-tuning page under the Build and Customize section, using the menu on the left.

![image](05-build-and-customise.png)

Select the button to add a Fine-tune model, select the gpt-4o-minimodel.

Fine-tune the model using the following configuration:                             

Model version: Select the default version
Model suffix: ft-travel
Connected AI resource: Select the connection that was created when you created your hub. Should be selected by default.                                         
Training data: Upload files

Upload file: Select the JSONL file you downloaded in a previous step.
Validation data: None
Task parameters: Keep the default settings

6. Fine-tuning will start and may take some time to complete.

   Note: Fine-tuning and deployment take approximately 50 mins depending on the training dataset, so you may need to check back periodically. You can already continue with the next step while you wait.

## Chat with a base model 

While you wait for the fine-tuning job to complete, you will chat with a base gpt-4o-mini model to assess how it performs.

1. In a new web browser window , open https://portal.azure.com/, opens in a new tab and sign in using azure credentials provided with the lab.

2. Access the Base_project-**** resource belongs to the Base Model deployment and click on the "Launch Studio".               

    ![05-base-project.png](05-base-project.png)

3. After logging into the Azure AI Foundry portal, Navigate to the Models + endpoints page under the My assets section, using the menu on the left. Ensure that the Base Model Lab AI Project is selected.

    ![05-models-and-endpoints.png](05-models-and-endpoints.png)

4. Select the + Deploy model button, and select the Deploy base model option.

5. Deploy a gpt-4o-mini model, which is the same type of model you used when fine-tuning.

    !!! note ""
        If your current AI resource location doesn't have quota available for the model you want to deploy, you will be asked to choose a different location where a new AI resource will be created and connected to your project.

6. When deployment is completed, select the Open in playground button.

7. Verify your deployed gpt-4o-model base model is selected in setup pane.

8. In the chat window, enter the query What can you do? and view the response. The answers are very generic. Remember we want to create a chat application that inspires people to travel.

9. Update the system message in the setup pane with the following prompt:  

```none
You are an AI assistant that helps people plan their holidays.
```

10. Select Apply changes, then select Clear chat, and ask again What can you do? As a response, the assistant may tell you that it can help you book flights, hotels and rental cars for your trip. You want to avoid this behavior.

11. Update the system message again with a new prompt:

```none
You are an AI travel assistant that helps people plan their trips. Your objective is to offer support for travel-related inquiries, such as visa requirements, weather forecasts, local attractions, and cultural norms. You should not provide any hotel, flight, rental car or restaurant recommendations. Ask engaging questions to help someone plan their trip and think about what they want to do on their holiday.
```

12. Select Apply changes, and Clear chat. 

13. Continue testing your chat application to verify it doesn't provide any information that isn't grounded in retrieved data. For example, ask the following questions and explore the model's answers:

```none
Where in Rome should I stay?I'm mostly there for the food. Where should I stay to be within walking distance of affordable restaurants?
Give me a list of five bed and breakfasts in Trastevere.
```

The model may provide you with a list of hotels, even when you instructed it not to give hotel recommendations. This is an example of                 inconsistent behavior. You will explore whether the fine-tuned model performs better in these cases.

14. Navigate to the Fine-tuning page under Build and customize to find your fine-tuning job and its status. If it's still running, you can opt to continue manually evaluating your deployed base model. If it's completed, you can continue with the next section.  

## Deploy the fine-tuned model 

When fine-tuning has successfully completed, you can deploy the fine-tuned model.

Select the fine-tuned model. Select the Metrics tab and explore the fine-tune metrics.

Deploy the fine-tuned model with the following configurations:

Deployment name: A unique name for your model, you can use the default
Deployment type: Standard
Tokens per Minute Rate Limit (thousands): 5K
Content filter: Default

3. Wait for the deployment to be complete before you can test it, this may take a while.

     Test the fine-tuned model

    Now that you deployed your fine-tuned model, you can test it like you tested your deployed base model.

    When the deployment is ready, navigate to the fine-tuned model and select Open in playground.

    Update the system message with the following instructions:

    ```none
    You are an AI travel assistant that helps people plan their trips.
    Your objective is to offer support for travel-related inquiries, such as visa requirements, weather forecasts, local attractions, and cultural norms.
    You should not provide any hotel, flight, rental car or restaurant recommendations.
    Ask engaging questions to help someone plan their trip and think about what they want to do on their holiday.
    ```

3. Test your fine-tuned model to assess whether its behavior is more consistent now. For example, ask the following questions again and explore the model's answers:

    ```none
    Where in Rome should I stay?
    ```

    ```none
    I'm mostly there for the food. Where should I stay to be within walking distance of affordable restaurants?
    ```

    ```none
    Give me a list of five bed and breakfasts in Trastevere
    ```

---
