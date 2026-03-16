# Create a Custom Copilot That Uses Your Own Data

Create a Generative AI App That Uses Your Own Data
Introduction
Retrieval Augmented Generation (RAG) is a technique used to build applications that integrate data from custom data sources into a prompt for a generative AI model. RAG is a commonly used pattern for developing custom copilots - chat-based applications that use a language model to interpret inputs and generate appropriate responses. 

Instructions
You can start by exploring the Microsoft Foundry portal.

1. In a web browser, open the Foundry portal at 
https://ai.azure.com
, opens in a new tab and sign in using your Azure credentials. Close any tips or quick start panes that are opened the first time you sign in, and if necessary use the Foundry logo at the top left to navigate to the home page, which looks similar to the following image (close the Help pane if it is open):

Username: qa-student-556-9sh56u@azure.labs.platform.qa.com

Password: U6LFC%tb

Microsoft Foundry landing page loads now. The Microsoft Foundry resource and projects section page of Microsoft Foundry looks similar to the following image.




Review the Azure AI Project
1. On the main page, you can view the available resources Foundry-proj-xxxxxx project and Foundry-hub-xxxxx in the lab.

2. The foundry project is deployed in this environment, you can click on the project Foundry-proj-xxxxxx to view the project endpoints, which looks similar to the following image:




3. Observe the Microsoft Foundry portal and left navigation pane.

Deploy models
You need two models to implement your solution:

An embedding model to vectorize text data for efficient indexing and processing.
A model that can generate natural language responses to questions based on your data.
1. In the Azure AI Foundry, in the navigation pane on the left under Project select the Models + endpointspage.

Note: Since the deployment takes time, the text-embedding-ada-002 and gpt-4o models are pre-provisioned in this lab so that learners can save time. The student account does not have permission to deploy the model, so the learner will see an exception if they try to deploy this model. Please ignore the error and make use of the pre-provisioned models which have already been deployed with the below settings which will allow you to generate text using the playground and chat with the model.




 2. Review the deployment of the model gpt-4o with the following settings by selecting model wizard: 




 3. Review the deployment of the  text-embedding-ada-002 model.




Add data to your project
The data for your copilot consists of a set of travel brochures in PDF format from the fictitious travel agency Margie's Travel. You can add them to the project.

Download the 
zipped archive of brochures
, opens in a new tab from https://github.com/cloudacademy/azure-lab-artifacts/blob/master/brochures.zip and extract it to a folder named brochures on your local file system.
In Foundry portal, in your project navigation pane, under My assets select the Data + indexes page.                                                            
, opens in a new tab
Select + New data.
In the Add your data wizard, expand the drop-down menu to select Upload files/folders.
Select Upload folder and select the brochures folder after unzipping the brouchers. This action should load six .pdf files.
Select Next and set the data name to brochures.
Wait for the folder to be uploaded and note that it contains several .pdf files.  



  8. Next click on Create button.

Create an index for your data
Now that you have added a data source to your project, you can use it to create an index in your Azure AI Search resource.

In Foundry portal, in your project, in the navigation pane on the left, under My assets, select the Data + indexes page.

In the Indexes tab, add a new index with the following settings:

Source location:
Data source: Data in Azure AI Foundry 
Select the brochures data source and click on Next
Index settings:
Select Azure AI Search service: Select the AzureAISearch connection to your Azure AI Search resource. 
Select the dropdown and choose "Connect other Azure AI Search resource" and "Add Connection".   It should look similar to the following screen after choosing the existing Search resource connection for this lab.  
, opens in a new tab
Vector index: brochures-index
Virtual machine: Auto select
Search settings:
Vector settings: Add vector search to this search resource
Azure OpenAI connection: Select the default Azure OpenAI resource for your hub.
Embedding model: text-embedding-ada-002
Embedding model deployment: Your deployment of the text-embedding-ada-002 model
  3.  Click on "Create vector Index". Wait for the indexing process to be completed, which can take appromimately 15 minutes. The index creation operation consists of the following jobs:

Crack, chunk, and embed the text tokens in your brochures data.
Create the Azure AI Search index.
Register the index asset  
Note: Please wait for the above three jobs to be finished and the status of the job should be completed to test the index.




Test the index
Before using your index in a RAG-based prompt flow, you can verify that it can be used to affect generative AI responses.

In the navigation pane, select the Playgrounds page and choose the "Try the Chat playground" under Chat Playground option.

On the Chat page, in the Setup pane, ensure that your gpt-4o-model deployment is selected. Then, in the main chat session panel, submit the prompt Where can I stay in New York?

Review the response, which should be a generic answer from the model without any data from the index.

In the Setup pane, expand the Add your data field, and then add the brochures-index project index and select the hybrid (vector + keyword) search type.

Note: Some users are finding newly created indexes unavailable right away. Refreshing the browser usually helps, but if you are still experiencing the issue where it can't find the index you may need to wait until the index is recognized.

After the index has been added and the chat session has restarted, resubmit the prompt Where can I stay in New York?

Review the response, which should be based on data in the index.




Create a RAG client app

Now that you have a working index, you can use the Azure OpenAI SDK to implement the RAG pattern in a client application. Now you can explore the code to accomplish this in a simple example.

Prepare the application configuration
, opens in a new tab
Return to the browser tab containing the Azure portal (keeping the Foundry portal open in the existing tab).

Use the [>_] button to the right of the search bar at the top of the page to create a new Cloud Shell in the Azure portal, selecting a PowerShell environment with no storage in your subscription.

The cloud shell provides a command-line interface in a pane at the bottom of the Azure portal. You can resize or maximize this pane to make it easier to work in.

Note: If you have previously created a cloud shell that uses a Bash environment, switch it to PowerShell.

In the cloud shell toolbar, in the Settings menu, select Go to Classic version (this is required to use the code editor).

Ensure you have switched to the classic version of the cloud shell before continuing.

In the cloud shell pane, enter the following commands to clone the GitHub repo containing the code files for this exercise (type the command, or copy it to the clipboard and then right-click in the command line and paste as plain text):

Copy code
rm -r mslearn-ai-foundry -f
git clone https://github.com/microsoftlearning/mslearn-ai-studio mslearn-ai-foundry
Tip: As you paste commands into the cloudshell, the output may take up a large amount of the screen buffer. You can clear the screen by entering the cls command to make it easier to focus on each task.

After the repo has been cloned, navigate to the folder containing the chat application code files:

Copy code
cd mslearn-ai-foundry/labfiles/rag-app/python
In the cloud shell command-line pane, enter the following command to install the OpenAI SDK library:

Copy code
python -m venv labenv
./labenv/bin/Activate.ps1
pip install -r requirements.txt openai
Enter the following command to edit the configuration file that has been provided:

Copy code
code .env
The file is opened in a code editor.

In the configuration file, replace the following placeholders:

your_openai_endpoint: The Open AI endpoint from your project's Overview page in the Foundry portal (be sure to select the Azure OpenAI capability tab).
your_openai_api_key The Open AI API key from your Foundry's Keys and Endpoint's page in the Azure portal (you can select one of the keys available).

your_chat_model: The name you assigned to your gpt-4o model deployment, from the Models + endpoints page in the Foundry portal (the default name is gpt-4o-model).
your_embedding_model: The name you assigned to your text-embedding-ada-002 model deployment, from the Models + endpoints page in the Foundry portal (the default name is text-embedding-ada-002).
your_search_endpoint: The URL for your Azure AI Search resource. You will find this in the Management center in the Foundry portal.
your_search_api_key: The API key for your Azure AI Search resource. You will find this in the Management center in the Foundry portal.
your_index: Replace with your index name from the Data + indexes page for your project in the Foundry portal (it should be brochures-index).
After you have replaced the placeholders, in the code editor, use the CTRL+S command or Right-click > Save to save your changes and then use the CTRL+Q command or Right-click > Quit to close the code editor while keeping the cloud shell command line open.

Explore code to implement the RAG pattern
, opens in a new tab
Enter the following command to edit the code file that has been provided:

Copy code
code rag-app.py
Review the code in the file, noting that it:

Creates an Azure OpenAI client using the endpoint, key, and chat model.
Creates a suitable system message for a travel-related chat solution.
Submits a prompt (including the system and a user message based on the user input) to the Azure OpenAI client, adding:
Connection details for the Azure AI Search index to be queried.
Details of the embedding model to be used to vectorize the query*.
Displays the response from the grounded prompt.
Adds the response to the chat history.
* The query for the search index is based on the prompt, and is used to find relevant text in the indexed documents. You can use a keyword-based search that submits the query as text, but using a vector-based search can be more efficient - hence the use of an embedding model to vectorize the query text before submitting it.

Use the CTRL+Q command to close the code editor without saving any changes, while keeping the cloud shell command line open.

Run the chat application
, opens in a new tab
In the cloud shell command-line pane, enter the following command to run the app:

Copy code
python rag-app.py
When prompted, enter a question, such as Where should I go on vacation to see architecture? and review the response from your generative AI model.

Note that the response includes source references to indicate the indexed data in which the answer was found.

Try a follow-up question, for example Where can I stay there?

When you are finished, enter quit to exit the program. Then close the cloud shell pane.

Summary:

In this lab step, you have explored the data, indexing and tested the index in the prompt flow.
