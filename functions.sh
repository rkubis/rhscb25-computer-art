# Define URL for Texter tool
COMPUTER_ART_TEXTER_URL="https://tholman.com/texter/"
# Define URL for Jackson Pollock tool
COMPUTER_ART_POLLOCK_URL="http://jacksonpollock.org/"
# Define URL for Spirograph tool
COMPUTER_ART_SPIROGRAPH_URL="https://nathanfriend.io/inspiral-web/"
#Define URL for Suno AI tool
COMPUTER_ART_SUNO_URL="https://suno.com/"
# Define the server for uploading files
COMPUTER_ART_UPLOAD_URL="http://radimkubis.cz/rhscb25/gallery/upload.php"

function openurl() {
    # Search for firefox command
    firefox_cmd=$(which firefox 2>/dev/null)

    # Check if firefox command exists
    if [ -z "$firefox_cmd" ]; then
        # Print URL if firefox is not present
        echo "Please go to $1"
    else
        # Open URL in firefox if available
        firefox $1
    fi
}

# Open page with Texter online tool
function texter() {
    openurl $COMPUTER_ART_TEXTER_URL
}

# Open page with Jackson Pollock online tool
function pollock() {
    openurl $COMPUTER_ART_POLLOCK_URL
}

# Open page with Spirograph online tool
function spirograph() {
    openurl $COMPUTER_ART_SPIROGRAPH_URL
}

# Open page with Suno AI online tool
function suno() {
    openurl $COMPUTER_ART_SUNO_URL
}

# Upload a file to the server
function upload() {
    # Check if file is specified
    if [ -z "$1" ]; then
        # Log error if file is not specified
        >&2 echo "ERROR: Please specify a file to upload: upload <path_to_file>"
        # Return error code 2
        return 2
    fi

    # Check if one file specified only
    if [ "$#" -ne 1 ]; then
        # Log error if more than one file specified
        >&2 echo "ERROR: Please specify one file to upload only: upload <path_to_file>"
        # Return error code 2
        return 2
    fi

    # Check if specified file exists
    if [ -f "$1" ]; then
        # Upload file to the server if it exists

        # Get current timestamp
        timestamp=$(date +%s%N)

        # Get base name of file with extension
        filename=$(basename -- "$1")
        # Get extension of file
        extension="${filename##*.}"
        # Get name of file without extension
        filename="${filename%.*}"

        # Construct target file name on the server
        target_name=$filename-$timestamp.$extension

        # Log info about uploading
        echo "Uploading the file '$1' to the server as '$target_name'..."
        # Upload file
        curl -X POST -H "Content-Type: multipart/form-data" -F "image=@$1" -F "name=$target_name" $COMPUTER_ART_UPLOAD_URL
    else
        # Log error if specified file does not exist
        >&2 echo "The file '$1' does not exist."
        # Return error code 2
        return 2
    fi
}

# Remove all defined functions from terminal
function unsource() {
    # Remove openurl function
    unset openurl
    # Remove texter function
    unset texter
    # Remove pollock function
    unset pollock
    # Remove spirograph function
    unset spirograph
    # Remove upload function
    unset upload
    # Remove unsource function
    unset unsource
}

