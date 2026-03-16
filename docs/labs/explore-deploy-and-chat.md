# explore-deploy-and-chat.md

https://app.qa.com/lab/explore-deploy-and-chat-with-language-models-in-the-microsoft-foundry/session-page/

Explore and compare the language models in the Microsoft Foundry
Introduction
The Microsoft Foundry's model catalog serves as a central repository where you can explore and use a variety of models, facilitating the creation of your generative AI scenario.  In this lab, you will explore the model catalog in Microsoft Foundry.

Instructions
You can start by exploring the Microsoft Foundry portal.

1. In a web browser, open the Foundry portal at 
https://ai.azure.com
, opens in a new tab and sign in using your Azure credentials. Close any tips or quick start panes that are opened the first time you sign in, and if necessary use the Foundry logo at the top left to navigate to the home page, which looks similar to the following image (close the Help pane if it is open):

Username: qa-student-3310-ss0ne4@azure.labs.platform.qa.com

Password: aL#BT^Bu

Microsoft Foundry landing page loads now. The Microsoft Foundry resource and projects section page of Microsoft Foundry looks similar to the following image.




Review the Azure AI Project

1. An Azure AI hub provides a collaborative workspace within which you can define one or more projects. You can review the project and Azure AI hub.

2. You need an Azure AI hub in your Azure subscription to host projects. Click on Lab AI Project resource.




3. Observe the Microsoft Foundry portal and left navigation pane.

4. Click on Microsoft Foundry icon on the left corner to go back to the main page. Review the information on the home page.

5. In the home page, in the Explore models and capabilities section, search for the gpt-4o model; which you will use in our project.




6. In the search results, select the gpt-4o model to see its details.

7. Read the description and review the other information available on the Details tab.




8. On the gpt-4o page, view the Benchmarks tab to see how the model compares across some standard performance benchmarks with other models that are used in similar scenarios.




9. Use the back arrow (←) next to the gpt-4o page title to return to the model catalog.

10. Search for gpt-4o-mini.




11.  View the details and benchmarks for the gpt-4o-mini model.




Compare models
You have reviewed two different models, both of which could be used to implement a generative AI chat application. Now let's compare the metrics for these two models visually.

1. Use the back arrow (←) to return to the model catalog.

2. Select Compare models. A visual chart for model comparison is displayed with a selection of common models.




3. In the Models to compare pane, note that you can select popular tasks, such as question answering to automatically select commonly used models for specific tasks.

4. Use the Clear all models (🗑) icon to remove all of the pre-selected models.

5. Use the + Model to compare button to add the gpt-4o model to the list. Then use the same button to add the gpt-4o-mini  model to the list.

6. Review the chart, which compares the models based on Quality Index (a standardized score indicating model quality) and Cost. You can see the specific values for a model by holding the mouse over the point that represents it in the chart.

7. In the X-axis dropdown menu, under Quality, select the following metrics and observe each resulting chart before switching to the next:

   Accuracy
   Quality index
8. Based on the benchmarks, the gpt-4o model looks like offering the best overall performance, at a lower cost.

9. In the list of models to compare, select the gpt-4o model to re-open its benchmarks page.

10. In the page for the gpt-4o model page, select the Overview tab to view the model details.

Note: Since the deployment takes time, the gpt-4o and gpt-4o-mini models are pre-provisioned in this lab so that learners can save time. The student account does not have permission to deploy the model, so the learner will see an exception if they try to deploy this model. Please ignore the error and make use of the pre-provisioned gpt-4o model which has already been available with the below settings which will allow you to generate text using the playground and chat with the model.

Chat with the gpt-4o model
, opens in a new tab
When your project is created, the chat playground will be available so you can test your model in the playground:

1. Click on Microsoft Foundry icon on the left corner, and select the Resource - Lab AI Project. In the navigation menu, select the Playgrounds option and select "Try the Chat playgorund"




2. In the chat playground, in the Setup pane, ensure that your gpt-4o model is selected and in the Give the model instructions and context field, set the system prompt to

Copy code
You are an AI assistant that helps solve problems.
3. Select Apply changes to update the system prompt.

4. In the chat window, enter the following query
I have a fox, a chicken, and a bag of grain that I need to take over a river in a boat. I can only take one thing at a time. If I leave the chicken and the grain unattended, the chicken will eat the grain. If I leave the fox and the chicken unattended, the fox will eat the chicken. How can I get all three things across the river without anything being eaten?

View the response. Then, enter the following follow-up query:

Copy code
Explain your reasoning.
Chat with the gpt-4o-mini model
, opens in a new tab
Now you can chat with the new model in the playground.

1. In the navigation bar, select Playgrounds. Then select the Open in playground.

2. In the chat playground, in the Setup pane, ensure that your gpt-4o-mini model is selected and in the chat box, provide the first line as

System message: You are an AI assistant that helps solve problems. (the same system prompt you used to test the gpt-4o model, but since there is no system message setup, we're providing it in the first chat for context.)

3. On a new line in the chat window (below your system message), enter the following query

Copy code

I have a fox, a chicken, and a bag of grain that I need to take over a river in a boat. I can only take one thing at a time. If I leave the chicken and the grain unattended, the chicken will eat the grain. If I leave the fox and the chicken unattended, the fox will eat the chicken. How can I get all three things across the river without anything being eaten?
View the response. Then, enter the following follow-up query:

Copy code
Explain your reasoning.
Perform a further comparison
1.Use the drop-down list in the Setup pane to switch between your models, testing both models with the following puzzle (the correct answer is 40!):

Copy code

I have 53 socks in my drawer: 21 identical blue, 15 identical black and 17 identical red. The lights are out, and it is completely dark. How many socks must I take out to make 100 percent certain I have at least one pair of black socks?
Reflect on the models 
, opens in a new tab
You have compared two models, which may vary in terms of both their ability to generate appropriate responses and in their cost. In any generative scenario, you need to find a model with the right balance of suitability for the task you need it to perform and the cost of using the model for the number of requests you expect it to have to handle.

The details and benchmarks provided in the model catalog, along with the ability to visually compare models provides a useful starting point when identifying candidate models for a generative AI solution. You can then test candidate models with a variety of system and user prompts in the chat playground.

Summary
In this lab step,  you have explored both models, consider what model you would choose now for your use case.  

Report lab step feedback
