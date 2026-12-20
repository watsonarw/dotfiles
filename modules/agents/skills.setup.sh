#!/usr/bin/env bash
set -euo pipefail

script_dir=$(dirname "$0")
lib_dir="$script_dir/../../lib"
. "$lib_dir/lib-loader.sh"
load_libs "$lib_dir"

agents_home="${HOME}/.agents"

link_skills() {
  style bold "Linking skills"

  safe_link_into_dir "${script_dir}/skills" "${agents_home}/skills"
}

install_skills_from_file() {
  local skills_file source names
  local -a skill_names

  skills_file="$1"
  style dim "Installing skills from ${skills_file}"
  while read -r source names; do
    [[ -z "${source}" || "${source}" == \#* ]] && continue
    read -ra skill_names <<< "${names}"
    skills add \
      "${source}" \
      --skill "${skill_names[@]}" \
      --global \
      --audit \
      --quiet \
      --yes \
      < /dev/null
  done < "${skills_file}"
}

install_skills() {
  local skills_file

  style bold "Installing skills"
  for skills_file in $(enabled_module_files '*.skills'); do
    install_skills_from_file "${skills_file}"
  done
}

main() {
  style bold underline blue "Setting up skills"

  link_skills
  install_skills

  style green "Skills setup complete"
}

main
