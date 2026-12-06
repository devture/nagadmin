# Add strict TLS to the upstream transports without replacing the relay config.
BEGIN {
    print "SMARTHOST_CONFIGURED = !eq{${env{SMARTHOST}{$value}{}}}{}"
}

/^[a-zA-Z0-9_]+:$/ {
    smarthost_transport = ($0 ~ /^remote_smtps?:$/)
}

smarthost_transport && /^  hosts_require_auth = / {
    sub(/ = /, " = ${if SMARTHOST_CONFIGURED {")
    print $0 "}{}}"
    # remote_smtp also handles direct-to-MX when SMARTHOST is empty.
    print "  hosts_require_tls = ${if SMARTHOST_CONFIGURED {*}{}}"
    print "  tls_verify_hosts = ${if SMARTHOST_CONFIGURED {*}{}}"
    print "  tls_verify_certificates = system"
    print "  tls_verify_cert_hostnames = *"
    print "  tls_sni = ${if SMARTHOST_CONFIGURED {$host}{}}"
    auth_transports++
    next
}

/^  client_condition = / {
    # Preserve the upstream password condition and gate outbound AUTH on verified TLS.
    sub(/ = /, " = ${if and{ {SMARTHOST_CONFIGURED} {eq{$tls_out_certificate_verified}{1}} } {")
    $0 = $0 "}{false}}"
    authenticators++
}

{ print }

END {
    if (auth_transports != 2 || authenticators != 3) {
        print "Unexpected upstream Exim transport or authenticator configuration" > "/dev/stderr"
        exit 1
    }
}
