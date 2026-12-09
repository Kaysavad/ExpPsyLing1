#!/usr/bin/env bash
# Update permissions of /etc/ucloud and start SSH server
if [[ -n "${UCLOUD_PUBLIC_SSH:-}" ]]; then
  sudo chmod 555 /etc/ucloud
  sudo /etc/init.d/ssh start
fi




EXTRA_ARGS=()



if [ -n "$UCLOUD_INFERENCE_SERVER_BASE_0" ] && [ -n "$UCLOUD_INFERENCE_SERVER_TOKEN_0" ]; then
  export "OPENAI_API_BASE_URL=$UCLOUD_INFERENCE_SERVER_BASE_0"
  export "OPENAI_API_KEY=$UCLOUD_INFERENCE_SERVER_TOKEN_0"
  echo "export OPENAI_API_BASE_URL=$UCLOUD_INFERENCE_SERVER_BASE_0" >> "/home/$USER/.bashrc"
  echo "export OPENAI_API_KEY=$UCLOUD_INFERENCE_SERVER_TOKEN_0" >> "/home/$USER/.bashrc"
fi





echo -e "======================"
echo -e "== Start JupyterLab =="
echo -e "======================\n"

jupyter lab --NotebookApp.token='' --port=8888