if [[ "$(id -un)" == 'amcintosh3' ]];
then

    # Maven version used by TTO
    export M1_HOME="/usr/local/Cellar/maven/3.9.1"
    export PATH="${M1_HOME}/bin:${PATH}"

    # ZIA-CERT-STORE-MANAGED profile.d sourcing
    if [ -d /etc/profile.d ]; then
    for _zia_f in /etc/profile.d/*.sh; do [ -f "$_zia_f" ] && . "$_zia_f"; done
    unset _zia_f
    fi
    # ZIA-CERT-STORE-MANAGED-END

    # export NODE_EXTRA_CA_CERTS=$DOTFILES_DIR/ssl/netskope.pem
    # --- Custom SSL cert overrides (must be AFTER the ZIA block above) ---
    export SSL_CERT_FILE="$DOTFILES_DIR/ssl/zscaler-ca-bundle.pem"
    export REQUESTS_CA_BUNDLE="$DOTFILES_DIR/ssl/zscaler-ca-bundle.pem"
    export CURL_CA_BUNDLE="$DOTFILES_DIR/ssl/combined-ca-bundle.pem"
    export NODE_EXTRA_CA_CERTS="$DOTFILES_DIR/ssl/zscaler-ca-bundle.pem"
    # export PIP_TRUSTED_HOSTS="pypi.org files.pythonhosted.org pypi.python.org"
    export CARGO_HTTP_CAINFO="/etc/ssl/certs/ca-bundle.pem"

    # TTO Tomcat
    export JAVA_HOME=`/usr/libexec/java_home -v 25`
    export CATALINA_HOME="/usr/local/intuit_apache-tomcat"
    alias starttomcat='$CATALINA_HOME/bin/catalina.sh start'
    alias cdtomcat='cd $CATALINA_HOME'

    # A few tools
    alias claude-commit="$HOME/work/tools/claude-commit/bin/claude-commit --copy"
    alias ccc="$HOME/work/tools/claude-commit/bin/claude-commit --commit"
    alias ct="$DOTFILES_DIR/bin/claude_startup.sh"
    alias ctd="$DOTFILES_DIR/bin/claude_startup.sh -d"
    alias plan="cd $HOME/work/docs/plans; $DOTFILES_DIR/bin/claude_startup.sh"
    alias hsx="$HOME/Personal/hsx-cli/.venv/bin/hsx"
    alias kanban="$HOME/.local/bin/kanban-tui"
    alias onsite="$HOME/work/tools/onsite-calc/.venv/bin/onsite"
    alias pager-duty="$HOME/work/tools/pager-duty-cli/.venv/bin/pager-duty"
    alias pod-tools="$HOME/work/tools/pod-tools/.venv/bin/pod-tools"
    alias snip="$HOME/Personal/snip/.venv/bin/snip"
    alias what="$HOME/work/tools/what/node_modules/.bin/what-cli"

    alias tto_format="mvn com.spotify.fmt:fmt-maven-plugin:format"
    alias yamlval="$HOME/work/tools/yaml-validation/bin/python -c 'import yaml, sys; print(yaml.safe_load(sys.stdin))' < $1"

    # Kubectl for IKS
    function switchenv {
        APP=$1;
        ENV=$2;
        REGION="usw2"
        SERVICE="service"

        if [[ $ENV == "prod" ]] || [[ $ENV == "prd" ]]; then
            ENV="prd"
            REGION="use2"
        elif [[ $ENV == "pref" ]] || [[ $ENV == "prf" ]]; then
            ENV="prf"
            REGION="use2"
        fi

        if [[ $APP == "xmltrans" ]] || [[ $APP == "xml" ]]; then
            THE_APP="xmltransform"
        elif [[ $APP == "bi" ]]; then
            THE_APP="turbotaxonlineanalytics"
            SERVICE=""
        elif [[ $APP == "tto24" ]] || [[ $APP == "ty24" ]]; then
            THE_APP="turbotaxonlinety24"
            SERVICE=""
        elif [[ $APP == "tto25" ]] || [[ $APP == "ty25" ]]; then
            THE_APP="turbotaxonlinety25"
            SERVICE=""
        else
            THE_APP=$APP
        fi

        cp "${HOME}/.kube/developer@canadatax-${THE_APP}${SERVICE}-${REGION}-${ENV}" "${HOME}/.kube/config"
        export KUBECONFIG="${HOME}/.kube/developer@canadatax-${THE_APP}${SERVICE}-${REGION}-${ENV}"
    }

fi
