import boto3

def lambda_handler(event, context):
    print("[ALERTA] Detectando fallo en el nuevo despliegue. Iniciando Rollback...")
    ssm = boto3.client('ssm', region_name='us-east-1')
    
    # Comando de Systems Manager para revertir los contenedores en el EC2
    response = ssm.send_command(
        Targets=[{'Key': 'tag:Name', 'Values': ['Servidor-DevOps-STF']}],
        DocumentName="AWS-RunShellScript",
        Parameters={'commands': ['cd /home/ubuntu/stf-devops-platform/app_financiera && docker-compose restart']}
    )
    
    return {
        "statusCode": 200,
        "body": "Rollback ejecutado exitosamente vía SSM."
    }
