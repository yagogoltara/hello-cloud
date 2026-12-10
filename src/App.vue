<script setup>
import { ref } from 'vue'

const executions = ref(0)
const stages = [
  { icon: '</>', title: 'Tudo começa no código.', description: 'Uma aplicação simples, feita com Vue e Vite.', tag: '01 · Code' },
  { icon: '[+]', title: 'Próxima parada: container.', description: 'Empacote a aplicação e leve seu ambiente junto.', tag: '02 · Build' },
  { icon: '↗', title: 'Do commit para a nuvem.', description: 'Automatize o caminho com sua própria pipeline.', tag: '03 · Deploy' },
]
</script>

<template>
  <div class="shell">
    <header class="header">
      <div class="brand">
        <span class="brand-icon" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round">
            <path d="M7 18H6a4 4 0 0 1-.7-7.94 6 6 0 0 1 11.5-1.8A5 5 0 0 1 18 18h-1" />
            <path d="m9 15 3-3 3 3m-3-3v9" />
          </svg>
        </span>
        hello cloud.
      </div>
      <span class="header-label"><span class="dot" aria-hidden="true"></span> playground <span class="label-detail">/ v1.0</span></span>
    </header>

    <main>
      <section class="hero" aria-labelledby="greeting">
        <div>
          <div class="eyebrow">Pequeno app. Grandes possibilidades.</div>
          <h1 id="greeting">Hello,<br /><span>Cloud!</span></h1>
          <p class="intro">Toda jornada na nuvem começa com um primeiro deploy. Este é o ponto de partida da sua.</p>
          <button class="run-button" type="button" @click="executions++">
            <span aria-hidden="true">&gt;_</span> Executar hello world <span aria-hidden="true">↗</span>
          </button>
        </div>
        <div class="terminal-wrap">
          <div class="terminal" role="region" aria-label="Terminal demonstrativo">
            <div class="terminal-bar" aria-hidden="true"><i></i><i></i><i></i><span>hello-cloud-world ~</span></div>
            <div class="terminal-body">
              <p class="comment"># uma ideia pronta para ganhar o mundo</p>
              <p><span class="prompt">❯</span> echo "Hello, Cloud!"</p>
              <div role="status" aria-live="polite" aria-atomic="true">
                <p class="output">Hello, Cloud! ☁</p>
                <p class="muted">{{ executions ? `Mensagem executada ${executions} ${executions === 1 ? 'vez' : 'vezes'}.` : 'Seu próximo deploy começa aqui.' }}</p>
              </div>
              <p class="last-line" aria-hidden="true"><span class="prompt">❯</span><span class="cursor"></span></p>
            </div>
          </div>
          <div class="terminal-caption"><span class="dot" aria-hidden="true"></span> feito para experimentar</div>
        </div>
      </section>

      <section class="pipeline" aria-labelledby="pipeline-title">
        <div class="section-heading">
          <h2 id="pipeline-title" class="section-label">Uma ideia de caminho</h2>
          <span>Fluxo ilustrativo · sua pipeline vem depois</span>
        </div>
        <ol class="stages">
          <li v-for="(stage, index) in stages" :key="stage.title" class="stage">
            <div class="stage-top"><span class="stage-icon" aria-hidden="true">{{ stage.icon }}</span><span class="stage-number" aria-hidden="true">0{{ index + 1 }} / 03</span></div>
            <h3>{{ stage.title }}</h3>
            <p>{{ stage.description }}</p>
            <span class="tag">{{ stage.tag }}</span>
          </li>
        </ol>
      </section>
    </main>
    <footer class="footer"><span>Construído com Vue + Vite · Movido por curiosidade.</span><span>write. build. ship. repeat.</span></footer>
  </div>
</template>
