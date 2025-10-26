import boto3
ec2 = boto3.resource('ec2')

instances = ec2.create_instances(
        ImageId="ami-020cba7c55df1f615",
        MinCount=1,
        MaxCount=1,
        InstanceType="t2.micro"
    )
