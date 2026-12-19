import { defineConfig } from 'lint-staged/config'

export default defineConfig({
  '*': 'prettier --ignore-unknown --write'
})
