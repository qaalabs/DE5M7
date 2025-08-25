# Lab ~ Explore the Components and Tools of the Azure AI Foundry

Azure AI Foundry is a comprehensive web portal that consolidates a range of Azure AI services into a unified development environment. With Azure AI Foundry, you can achieve the following tasks:

- Deploy models from the model catalog to real-time inferencing endpoints for client application utilization.
- Deploy and test generative AI models using the Azure OpenAI service.
- Integrate data from custom sources to support a retrieval-augmented generation (RAG) approach for prompt engineering in generative AI models.
- Utilize prompt flow to define workflows that integrate models, prompts, and custom processing.
- Implement content safety filters within a generative AI solution to mitigate potential risks.
- Enhance a generative AI solution by incorporating multiple AI capabilities through Azure AI services.

## Learning objectives

**Upon completion of this intermediate-level lab, you will be able to:**

- Create an Azure AI hub and AI projects
- Understand the different AI models and prompt flows
- Fine-tuning the existing models and understanding the content filters

This lab takes approximately **20** minutes to complete.

!!! info "For this lab you need to navigate to QA Platform and login using the credentials provided"

---

## Step 1: Logging in to the Microsoft Azure Portal

The Microsoft Azure portal is a browser-based graphical user interface (GUI) to help you manage resources in Azure. Although there are other ways to manage resources in Azure, such as the application programming interface (API) and command line interface (CLI), the portal is the simplest place to start.

## Step 2: Analyse the Key Components and Tools Featured in Azure AI Foundry

You can start by exploring the Azure AI Foundry portal.

1. In a web browser, open https://ai.azure.com ~ opens in a new tab

    !!! success "Sign in using your Azure credentials."

2. Click on the **Azure AI Foundry** icon on the left-hand side.

    The hub and projects section page of Azure AI Foundry looks similar to the following image:

    !!! example ""
        ![ai-foundry](../img/01-ai-foundry-new.png)

3. Review the information on the home page, noting the options to **explore models and capabilities**, **create new** projects, and **view all resources**.

## Step 3: Review the Azure AI hub and Project

An Azure AI hub provides a collaborative workspace within which you can define one or more projects. You can review the project and Azure AI hub.

You need an Azure AI hub in your Azure subscription to host projects. As part of this lab step, the hub is provisioned ahead of time (which is what you will review in this lab).

1. Click on the **Project (Hub)** ~ link in the format `hub-aaaa9999-aih` ~ resource to jump into the Hub and project.  

2. As the Azure AI hub and project have been already pre-provisioned in this lab, it should look similar to the following image:

    !!! example ""
        ![ca-hub](../img/01-ca-hub.png)

3. Open a new browser tab (leaving the Azure AI Foundry tab open) and browse to the Azure portal at https://portal.azure.com, opens in a new tab, signing in with your Azure credentials if prompted.  

4. Browse to the only available resource group where your Azure AI hub was created, and view the Azure resources that have been created.

    !!! example ""
        ![azure-resources](../img/01-azure-resources.png)

5. Return to the Azure AI Foundry portal browser tab.

6. View each of the pages in the pane on the left side of the page for your Azure AI hub, and note the artifacts you can view and manage. On the Management Center page, you can select Connected resources, either under your hub or your project, and observe that connections to Azure OpenAI and AI services have already been created.

    !!! example ""
        ![connected-resources](../img/01-connected-resources-new.png)

7. If you are on the Management Center page, select **Go to Project**  (the last menu item on the bottom left)

## Step 4: Deploy and test gpt-4o-mini Model

You can use a project to create complex AI solutions based on generative AI models. A full exploration of all of the development options available in the Azure AI Foundry portal is beyond the scope of this exercise, but we'll explore some basic ways in which you can work with models in a project.

!!! note "Since the deployment takes time, the gpt-4o-mini model is pre-provisioned in this lab so that learners can save time."
    The student account does not have permission to deploy the model, so the learner will see an exception if they try to deploy this model. Please ignore the error and make use of the pre-provisioned gpt-4o-mini model which has already been available with the below settings which will allow you to generate text using the playground and chat with the model.

The gpt-4o-mini model has been deployed with the following settings.

| Description                  | Value                                   |
|------------------------------|-----------------------------------------|
| Deployment name              | A unique name for your model deployment |
| Deployment type              | Standard                                |
| Model version                | Select the default version              |
| AI resource                  | Select the resource created previously  |
| Tokens per Minute Rate Limit | 5K                                      |
| Content Filter               | DefaultV2                               |
| Enable dynamic quota         | Disabled                                |

---

1. In the navigation pane on of your Azure AI project, in the **My Assets** section, select the  **Models + Endpoints** menu iteme.

    You should see a page similar to this:

    !!! example ""
        ![manage-deployments](../img/01-manage-deployments.png)

    !!! note "Note: To save time - the model has already been provisioned"

2. Select the deployed model `gpt-model`, and click **Open in Playground**

3. In the **Chat Playground** page, ensure that your model deployment is selected in the **Deployment** section.

4. In the **chat window**, enter a query such as <mark>**What is AI?**</mark> and view the response.

    !!! example ""
        ![Chat Playground](../img/01-chat-playground.png)

---

## Summary

In this lab step, you have learned about the projects in Azure AI Foundry and explored the gpt-4o-mini Model deployment and tested the response.

---
<small><b>Source:
https://app.qa.com/lab/explore-the-components-and-tools-of-azure-ai-foundry/
</b></small>
