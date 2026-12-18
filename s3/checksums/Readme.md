## Create a new S3 bucket

'''md
aws s3 mb s3://checksums-example-ab-test
'''

## Create a file to do checksum on

'''md
echo "Hello World" > myfile.txt
'''

## Get a checksum of a file for md5
'''md
md5sum myfile.txt
# e59ff97941044f85df5297e1c302d260  myfile.txt
'''

## Upload file and look at its etag

'''
aws s3 cp myfile.txt s3://checksums-example-ab-test
aws s3api head-object --bucket checksums-example-ab-test --key myfile.txt
'''

## Different kind of checksum
'''
sudo apt-get install rhash -y
rhash --crc32 --simple myfile.txt
'''

'''sh
aws s3api put-object \
--bucket="checksums-example-ab-test" \
--key="myfilesha1.txt" \
--body="myfile.txt" \
--checksum-algorithm="SHA1" \
--checksum-sha1="648a6a6ffffdaa0badb23b8baf90b6168dd16b3a"
'''