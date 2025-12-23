if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -gx PATH $PATH /usr/local/bin /Applications/Docker.app/Contents/Resources/bin


# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/devanshu/Downloads/google-cloud-sdk/path.fish.inc' ]; . '/Users/devanshu/Downloads/google-cloud-sdk/path.fish.inc'; end

function aws-platform
    set -gx AWS_PROFILE platform
    echo "Switched to AWS profile: tenderd-platform (445263931455)"
    aws sso login --profile tenderd-platform >/dev/null 2>&1
    aws sts get-caller-identity
end

function aws-prod
    set -gx AWS_PROFILE prod
    echo "Switched to AWS profile: tenderd-production (280993255150)"
    aws sso login --profile tenderd-production >/dev/null 2>&1
    aws sts get-caller-identity
end

function aws-stage
    set -gx AWS_PROFILE stage
    echo "Switched to AWS profile: tenderd-staging (600558611593)"
    aws sso login --profile tenderd-staging >/dev/null 2>&1
    aws sts get-caller-identity
end



