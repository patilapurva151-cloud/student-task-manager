import mysql.connector

# Function for Database connection
def get_database_connection():

        # Database Connection Details
        connection = mysql.connector.connect(

            host = "gateway01.ap-southeast-1.prod.aws.tidbcloud.com",
            user =  "3Rz3HFaMNVcNwY6.root",
            password =  "7JCoV2A3gjAHpXus",
            database = "student_task_manager",
            port=4000

            
        )

        return connection