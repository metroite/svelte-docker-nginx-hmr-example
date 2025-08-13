<script>
  import { base } from "$app/paths";
  import { env } from "$env/dynamic/public";
</script>

<h1 class="text-4xl">
  Welcome to the rizque module
  <span>{import.meta.env.PACKAGE_NAME}@{import.meta.env.PACKAGE_VERSION}</span>
  at base <span class="font-mono font-800 text-lg">{base}</span>
  {#if env.PUBLIC_CONTAINER_NAME}
    in the container <span>{env.PUBLIC_CONTAINER_NAME}</span>
  {/if}
  via
  <span>
    SvelteKit
    <span class="i-carbon-logo-svelte p-5 text-red"></span>
  </span>
</h1>
<p>
  Visit <a href="https://svelte.dev/docs/kit" class="bg-blue-400"
    >svelte.dev/docs/kit</a
  > to read the documentation
</p>
<h2>env variables:</h2>
<table>
  <tbody>
    {#each Object.entries(import.meta.env).concat(Object.entries(env)) as variable}
      <tr>
        <td>
          {variable[0]}: {variable[1]}
        </td>
      </tr>
    {/each}
  </tbody>
</table>

<h3>7</h3>
