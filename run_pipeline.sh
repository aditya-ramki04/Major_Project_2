# create dataset
mkdir -p ~/data/sub-01/func
cd ~/data/sub-01/func
wget https://s3.amazonaws.com/openneuro/ds000030/ds000030_R1.0.4/uncompressed/sub-10159/func/sub-10159_task-rest_bold.nii.gz
mv sub-10159_task-rest_bold.nii.gz sub-01_task-rest_bold.nii.gz

# metadata
cd ~/data
echo '{"Name":"Test","BIDSVersion":"1.6.0"}' > dataset_description.json
echo '{"RepetitionTime":2.0}' > sub-01/func/sub-01_task-rest_bold.json

# fix naming
mv ~/data/sub-01 ~/data/sub-1
mv ~/data/sub-1/func/*.nii.gz ~/data/sub-1/func/sub-1_task-rest_run-1_bold.nii.gz
mv ~/data/sub-1/func/*.json ~/data/sub-1/func/sub-1_task-rest_run-1_bold.json

# run pipeline
mkdir -p ~/results/Recon/sub-1
docker run --rm -v /home/ubuntu/data:/data -v /home/ubuntu/results:/out pbfslab/deepprep:25.1.0 /data /out participant --participant_label 1 --bold_only --skip_bids_validation --bold_task_type rest
