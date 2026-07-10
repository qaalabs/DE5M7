# Lab 1 ~ Explore the Components and Tools of the Azure AI Foundry

Azure AI Foundry is a comprehensive web portal that consolidates a range of Azure AI services into a unified development environment. With Azure AI Foundry, you can achieve the following tasks:

- Deploy models from the model catalog to real-time inferencing endpoints for client application utilization
- Deploy and test generative AI models using the Azure OpenAI service
- Integrate data from custom sources to support a retrieval-augmented generation (RAG) approach for prompt engineering in generative AI models
- Utilize prompt flow to define workflows that integrate models, prompts, and custom processing
- Implement content safety filters within a generative AI solution to mitigate potential risks
- Enhance a generative AI solution by incorporating multiple AI capabilities through Azure AI services

## Learning objectives

**Upon completion of this intermediate-level lab, you will be able to:**

- Create an Azure AI hub and AI projects
- Understand the different AI models and prompt flows
- Explore the content filters available in Azure AI Foundry

This lab takes approximately **20** minutes to complete.

!!! info "For this lab you need to navigate to QA Platform and login using the credentials provided"

---

## Step 1: Explore the Microsoft Foundry portal

1. In a web browser, open the Foundry portal at https://ai.azure.com , opens in a new tab, and sign in using your Azure credentials.

    !!! tip "Close any tips or quick start panes that appear the first time you sign in, and close the Help pane if it's open. Use the Foundry logo at the top left to return to the home page if needed."

    !!! quote ""
        ![Azure AI Foundry landing page.](../img/01-ai-foundry-new.png)

2. Review the information on the home page and select each tab, noting the options to explore models and capabilities, create projects, and manage resources.

3. Review your Azure AI project. An Azure AI hub provides a collaborative workspace within which you can define one or more projects. You need an Azure AI hub in your Azure subscription to host projects.

    !!! note "As part of this lab, the hub has been provisioned ahead of time so you can go straight to reviewing it."

    !!! quote ""
        ![Azure AI hub overview, showing the project it contains.](../img/01-ca-hub.png)

4. Observe the Foundry portal navigation pane on the left, and view each page for your Azure AI project, noting the artifacts you can view and manage.

    !!! quote ""
        ![Management center navigation pane, showing the hub and project sections.](../img/01-connected-resources-new.png)

## Step 2: Deploy and review a model

1. In the navigation pane for your Azure AI project, under **My assets**, select **Models + endpoints**.

    !!! note "The gpt-4o model has already been deployed for you to save time during the lab. Your student account does not have permission to deploy models itself - if you try, you'll see an error. Ignore it and use the pre-provisioned gpt-4o deployment instead."

    !!! quote ""
        ![Model deployments list, showing the pre-provisioned gpt-4o model.](../img/01-manage-deployments.png)

2. Select the gpt-4o deployment, then on the deployment overview page select **Open in playground**.

    !!! quote ""
        ![Deployment selected with the Open in playground option available.](../img/01-open-in-playground.png)

3. In the Chat playground, confirm your model deployment is selected in the **Deployment** section.

4. In the navigation pane, select the **Overview** page for your Foundry resource to view its details.

    - The **resource** level relates to the Foundry resource created to support your project. It includes connections to Azure AI services and Foundry models, and provides a central place to manage user access to AI development projects.
    - The **project** level relates to your individual project, where you add and manage project-specific resources.

5. On the Overview page, select the link to the resource group associated with the resource. This opens a new browser tab in the Azure portal - sign in with your Azure credentials if prompted.

6. View the resource group in the Azure portal to see the Azure resources created to support your Foundry resource and project.

    !!! note "Resource names will differ from any screenshots, since they're generated per account, but the resource *types* will match."

    !!! quote ""
        ![Resource group showing the AI hub, project, AI services, key vault, and storage account.](../img/01-azure-resources.png)

## Step 3: Review project endpoints

1. The Foundry project includes endpoints that client applications use to connect to the project and the models and AI services it includes.

2. Back in the Foundry portal, in the Management center, select **Go to project**. On the project Overview page, view the **Endpoints and keys** section, which contains the endpoints and authorisation keys you'd use in application code to access:

    - The Foundry project and any models deployed in it
    - Azure OpenAI in Foundry models
    - Azure AI services

## Step 4: Test a generative AI model

1. In the navigation pane for your project, select **Playgrounds** > **Chat playground**, and confirm your gpt-4o deployment is selected in the **Deployment** section.

    !!! quote ""
        ![Chat playground with the Setup pane and chat history side by side.](../img/01-chat-playground.png)

2. In the Setup pane, in the **Give the model instructions and context** box, enter the following system message:

    ```text
    You are a history teacher who can answer questions about past events all around the world.
    ```

3. Apply the changes to update the system message.

4. In the chat window, enter a query, for example:

    ```text
    What are the key events in the history of Scotland?
    ```

5. Review the model's response.

---

## Summary

In this lab, you explored the Azure AI Foundry portal, reviewed an Azure AI project and its deployed gpt-4o model, checked the project's endpoints and keys, and tested the model in the chat playground with a custom system message.
