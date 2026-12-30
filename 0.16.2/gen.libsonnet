{
  // MetalLB Controller
  controller: {
    image: {
      // Allowed values: `"Always"`, `"IfNotPresent"`, `"Never"`
      withPullPolicy(pullPolicy): { controller+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { controller+: { image+: { repository: repository } } },
      withTag(tag): { controller+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      withEnabled(enabled): { controller+: { livenessProbe+: { enabled: enabled } } },
      withFailureThreshold(failureThreshold): { controller+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { controller+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { controller+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { controller+: { livenessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { controller+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraContainers(f): { controller+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { controller+: { tolerations: std.map(f, super.tolerations) } },
    readinessProbe: {
      withEnabled(enabled): { controller+: { readinessProbe+: { enabled: enabled } } },
      withFailureThreshold(failureThreshold): { controller+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { controller+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { controller+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { controller+: { readinessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { controller+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    serviceAccount: {
      withAnnotations(annotations): { controller+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { serviceAccount+: { annotations+: annotations } } },
      withCreate(create): { controller+: { serviceAccount+: { create: create } } },
      withName(name): { controller+: { serviceAccount+: { name: name } } },
    },
    strategy: {
      withType(type): { controller+: { strategy+: { type: type } } },
    },
    withAffinity(affinity): { controller+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { controller+: { affinity+: affinity } },
    withCommand(command): { controller+: { command: command } },
    withEnabled(enabled): { controller+: { enabled: enabled } },
    withExtraContainers(extraContainers): { controller+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { controller+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withImage(image): { controller+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { controller+: { image+: image } },
    withLivenessProbe(livenessProbe): { controller+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { controller+: { livenessProbe+: livenessProbe } },
    // Allowed values: `"all"`, `"debug"`, `"info"`, `"warn"`, `"error"`, `"none"`
    withLogLevel(logLevel): { controller+: { logLevel: logLevel } },
    withNodeSelector(nodeSelector): { controller+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { controller+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { controller+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { controller+: { podAnnotations+: podAnnotations } },
    withPriorityClassName(priorityClassName): { controller+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { controller+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { controller+: { readinessProbe+: readinessProbe } },
    withResources(resources): { controller+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { controller+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { controller+: { revisionHistoryLimit: revisionHistoryLimit } },
    withRuntimeClassName(runtimeClassName): { controller+: { runtimeClassName: runtimeClassName } },
    withServiceAccount(serviceAccount): { controller+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { controller+: { serviceAccount+: serviceAccount } },
    withStrategy(strategy): { controller+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { controller+: { strategy+: strategy } },
    withTolerations(tolerations): { controller+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { controller+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withWebhookMode(webhookMode): { controller+: { webhookMode: webhookMode } },
  },
  // CRD configuration
  crds: {
    // Enable CRDs
    withEnabled(enabled): { crds+: { enabled: enabled } },
    // Failure policy to use with validating webhooks
    //
    // Allowed values: `"Ignore"`, `"Fail"`
    withValidationFailurePolicy(validationFailurePolicy): { crds+: { validationFailurePolicy: validationFailurePolicy } },
  },
  // Values
  frrK8s: {
    // CRD configuration
    crds: {
      // Enable CRDs
      withEnabled(enabled): { 'frr-k8s'+: { crds+: { enabled: enabled } } },
      // Failure policy to use with validating webhooks
      //
      // Allowed values: `"Ignore"`, `"Fail"`
      withValidationFailurePolicy(validationFailurePolicy): { 'frr-k8s'+: { crds+: { validationFailurePolicy: validationFailurePolicy } } },
    },
    // FRR-K8s controller
    frrk8s: {
      // The FRR properties in the controller
      frr: {
        image: {
          // Allowed values: `"Always"`, `"IfNotPresent"`, `"Never"`
          withPullPolicy(pullPolicy): { 'frr-k8s'+: { frrk8s+: { frr+: { image+: { pullPolicy: pullPolicy } } } } },
          withRepository(repository): { 'frr-k8s'+: { frrk8s+: { frr+: { image+: { repository: repository } } } } },
          withTag(tag): { 'frr-k8s'+: { frrk8s+: { frr+: { image+: { tag: tag } } } } },
        },
        withDockerStartPath(dockerStartPath): { 'frr-k8s'+: { frrk8s+: { frr+: { dockerStartPath: dockerStartPath } } } },
        withImage(image): { 'frr-k8s'+: { frrk8s+: { frr+: { image: image } } } },
        // **Note:** This function merges passed data with existing values
        withImageMixin(image): { 'frr-k8s'+: { frrk8s+: { frr+: { image+: image } } } },
        withMetricsPort(metricsPort): { 'frr-k8s'+: { frrk8s+: { frr+: { metricsPort: metricsPort } } } },
        withResources(resources): { 'frr-k8s'+: { frrk8s+: { frr+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { 'frr-k8s'+: { frrk8s+: { frr+: { resources+: resources } } } },
        withSecureMetricsPort(secureMetricsPort): { 'frr-k8s'+: { frrk8s+: { frr+: { secureMetricsPort: secureMetricsPort } } } },
        withSecurityContext(securityContext): { 'frr-k8s'+: { frrk8s+: { frr+: { securityContext: securityContext } } } },
        // **Note:** This function merges passed data with existing values
        withSecurityContextMixin(securityContext): { 'frr-k8s'+: { frrk8s+: { frr+: { securityContext+: securityContext } } } },
        withTiniPath(tiniPath): { 'frr-k8s'+: { frrk8s+: { frr+: { tiniPath: tiniPath } } } },
      },
      frrMetrics: {
        withResources(resources): { 'frr-k8s'+: { frrk8s+: { frrMetrics+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { 'frr-k8s'+: { frrk8s+: { frrMetrics+: { resources+: resources } } } },
      },
      image: {
        // Allowed values: `"Always"`, `"IfNotPresent"`, `"Never"`
        withPullPolicy(pullPolicy): { 'frr-k8s'+: { frrk8s+: { image+: { pullPolicy: pullPolicy } } } },
        withRepository(repository): { 'frr-k8s'+: { frrk8s+: { image+: { repository: repository } } } },
        withTag(tag): { 'frr-k8s'+: { frrk8s+: { image+: { tag: tag } } } },
      },
      initContainers: {
        cpFrrFiles: {
          withResources(resources): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpFrrFiles+: { resources: resources } } } } },
          // **Note:** This function merges passed data with existing values
          withResourcesMixin(resources): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpFrrFiles+: { resources+: resources } } } } },
        },
        cpFrrStatus: {
          withResources(resources): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpFrrStatus+: { resources: resources } } } } },
          // **Note:** This function merges passed data with existing values
          withResourcesMixin(resources): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpFrrStatus+: { resources+: resources } } } } },
        },
        cpMetrics: {
          withResources(resources): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpMetrics+: { resources: resources } } } } },
          // **Note:** This function merges passed data with existing values
          withResourcesMixin(resources): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpMetrics+: { resources+: resources } } } } },
        },
        cpReloader: {
          withResources(resources): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpReloader+: { resources: resources } } } } },
          // **Note:** This function merges passed data with existing values
          withResourcesMixin(resources): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpReloader+: { resources+: resources } } } } },
        },
        withCpFrrFiles(cpFrrFiles): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpFrrFiles: cpFrrFiles } } } },
        // **Note:** This function merges passed data with existing values
        withCpFrrFilesMixin(cpFrrFiles): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpFrrFiles+: cpFrrFiles } } } },
        withCpFrrStatus(cpFrrStatus): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpFrrStatus: cpFrrStatus } } } },
        // **Note:** This function merges passed data with existing values
        withCpFrrStatusMixin(cpFrrStatus): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpFrrStatus+: cpFrrStatus } } } },
        withCpMetrics(cpMetrics): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpMetrics: cpMetrics } } } },
        // **Note:** This function merges passed data with existing values
        withCpMetricsMixin(cpMetrics): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpMetrics+: cpMetrics } } } },
        withCpReloader(cpReloader): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpReloader: cpReloader } } } },
        // **Note:** This function merges passed data with existing values
        withCpReloaderMixin(cpReloader): { 'frr-k8s'+: { frrk8s+: { initContainers+: { cpReloader+: cpReloader } } } },
      },
      livenessProbe: {
        withEnabled(enabled): { 'frr-k8s'+: { frrk8s+: { livenessProbe+: { enabled: enabled } } } },
        withFailureThreshold(failureThreshold): { 'frr-k8s'+: { frrk8s+: { livenessProbe+: { failureThreshold: failureThreshold } } } },
        withInitialDelaySeconds(initialDelaySeconds): { 'frr-k8s'+: { frrk8s+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        withPeriodSeconds(periodSeconds): { 'frr-k8s'+: { frrk8s+: { livenessProbe+: { periodSeconds: periodSeconds } } } },
        withSuccessThreshold(successThreshold): { 'frr-k8s'+: { frrk8s+: { livenessProbe+: { successThreshold: successThreshold } } } },
        withTimeoutSeconds(timeoutSeconds): { 'frr-k8s'+: { frrk8s+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Transforms each element using the function f.
      mapTolerations(f): { 'frr-k8s'+: { frrk8s+: { tolerations: std.map(f, super.tolerations) } } },
      readinessProbe: {
        withEnabled(enabled): { 'frr-k8s'+: { frrk8s+: { readinessProbe+: { enabled: enabled } } } },
        withFailureThreshold(failureThreshold): { 'frr-k8s'+: { frrk8s+: { readinessProbe+: { failureThreshold: failureThreshold } } } },
        withInitialDelaySeconds(initialDelaySeconds): { 'frr-k8s'+: { frrk8s+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        withPeriodSeconds(periodSeconds): { 'frr-k8s'+: { frrk8s+: { readinessProbe+: { periodSeconds: periodSeconds } } } },
        withSuccessThreshold(successThreshold): { 'frr-k8s'+: { frrk8s+: { readinessProbe+: { successThreshold: successThreshold } } } },
        withTimeoutSeconds(timeoutSeconds): { 'frr-k8s'+: { frrk8s+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      reloader: {
        withResources(resources): { 'frr-k8s'+: { frrk8s+: { reloader+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { 'frr-k8s'+: { frrk8s+: { reloader+: { resources+: resources } } } },
      },
      serviceAccount: {
        withAnnotations(annotations): { 'frr-k8s'+: { frrk8s+: { serviceAccount+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { 'frr-k8s'+: { frrk8s+: { serviceAccount+: { annotations+: annotations } } } },
        withCreate(create): { 'frr-k8s'+: { frrk8s+: { serviceAccount+: { create: create } } } },
        withName(name): { 'frr-k8s'+: { frrk8s+: { serviceAccount+: { name: name } } } },
      },
      strategy: {
        withType(type): { 'frr-k8s'+: { frrk8s+: { strategy+: { type: type } } } },
      },
      updateStrategy: {
        withType(type): { 'frr-k8s'+: { frrk8s+: { updateStrategy+: { type: type } } } },
      },
      withAffinity(affinity): { 'frr-k8s'+: { frrk8s+: { affinity: affinity } } },
      // **Note:** This function merges passed data with existing values
      withAffinityMixin(affinity): { 'frr-k8s'+: { frrk8s+: { affinity+: affinity } } },
      withCommand(command): { 'frr-k8s'+: { frrk8s+: { command: command } } },
      withEnabled(enabled): { 'frr-k8s'+: { frrk8s+: { enabled: enabled } } },
      // The FRR properties in the controller
      withFrr(frr): { 'frr-k8s'+: { frrk8s+: { frr: frr } } },
      withFrrMetrics(frrMetrics): { 'frr-k8s'+: { frrk8s+: { frrMetrics: frrMetrics } } },
      // **Note:** This function merges passed data with existing values
      withFrrMetricsMixin(frrMetrics): { 'frr-k8s'+: { frrk8s+: { frrMetrics+: frrMetrics } } },
      // The FRR properties in the controller
      //
      // **Note:** This function merges passed data with existing values
      withFrrMixin(frr): { 'frr-k8s'+: { frrk8s+: { frr+: frr } } },
      withImage(image): { 'frr-k8s'+: { frrk8s+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'frr-k8s'+: { frrk8s+: { image+: image } } },
      withInitContainers(initContainers): { 'frr-k8s'+: { frrk8s+: { initContainers: initContainers } } },
      // **Note:** This function merges passed data with existing values
      withInitContainersMixin(initContainers): { 'frr-k8s'+: { frrk8s+: { initContainers+: initContainers } } },
      withLivenessProbe(livenessProbe): { 'frr-k8s'+: { frrk8s+: { livenessProbe: livenessProbe } } },
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { 'frr-k8s'+: { frrk8s+: { livenessProbe+: livenessProbe } } },
      // Allowed values: `"all"`, `"debug"`, `"info"`, `"warn"`, `"error"`, `"none"`
      withLogLevel(logLevel): { 'frr-k8s'+: { frrk8s+: { logLevel: logLevel } } },
      withNodeSelector(nodeSelector): { 'frr-k8s'+: { frrk8s+: { nodeSelector: nodeSelector } } },
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { 'frr-k8s'+: { frrk8s+: { nodeSelector+: nodeSelector } } },
      withPodAnnotations(podAnnotations): { 'frr-k8s'+: { frrk8s+: { podAnnotations: podAnnotations } } },
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { 'frr-k8s'+: { frrk8s+: { podAnnotations+: podAnnotations } } },
      withPriorityClassName(priorityClassName): { 'frr-k8s'+: { frrk8s+: { priorityClassName: priorityClassName } } },
      withReadinessProbe(readinessProbe): { 'frr-k8s'+: { frrk8s+: { readinessProbe: readinessProbe } } },
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { 'frr-k8s'+: { frrk8s+: { readinessProbe+: readinessProbe } } },
      withReloader(reloader): { 'frr-k8s'+: { frrk8s+: { reloader: reloader } } },
      // **Note:** This function merges passed data with existing values
      withReloaderMixin(reloader): { 'frr-k8s'+: { frrk8s+: { reloader+: reloader } } },
      withResources(resources): { 'frr-k8s'+: { frrk8s+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { 'frr-k8s'+: { frrk8s+: { resources+: resources } } },
      withRuntimeClassName(runtimeClassName): { 'frr-k8s'+: { frrk8s+: { runtimeClassName: runtimeClassName } } },
      withSecretName(secretName): { 'frr-k8s'+: { frrk8s+: { secretName: secretName } } },
      withServiceAccount(serviceAccount): { 'frr-k8s'+: { frrk8s+: { serviceAccount: serviceAccount } } },
      // **Note:** This function merges passed data with existing values
      withServiceAccountMixin(serviceAccount): { 'frr-k8s'+: { frrk8s+: { serviceAccount+: serviceAccount } } },
      withStrategy(strategy): { 'frr-k8s'+: { frrk8s+: { strategy: strategy } } },
      // **Note:** This function merges passed data with existing values
      withStrategyMixin(strategy): { 'frr-k8s'+: { frrk8s+: { strategy+: strategy } } },
      withTolerateMaster(tolerateMaster): { 'frr-k8s'+: { frrk8s+: { tolerateMaster: tolerateMaster } } },
      withTolerations(tolerations): { 'frr-k8s'+: { frrk8s+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { 'frr-k8s'+: { frrk8s+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      withUpdateStrategy(updateStrategy): { 'frr-k8s'+: { frrk8s+: { updateStrategy: updateStrategy } } },
      // **Note:** This function merges passed data with existing values
      withUpdateStrategyMixin(updateStrategy): { 'frr-k8s'+: { frrk8s+: { updateStrategy+: updateStrategy } } },
      withWebhookMode(webhookMode): { 'frr-k8s'+: { frrk8s+: { webhookMode: webhookMode } } },
    },
    // Helpers to construct a single item of `imagePullSecrets`.
    //
    // Secrets used for pulling images
    imagePullSecrets: {
      withName(name): { name: name },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { 'frr-k8s'+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapImagePullSecretsByName(name, transformFunc): { 'frr-k8s'+: { imagePullSecrets: [if c.name == name then transformFunc(c) else c for c in super.imagePullSecrets] } },
    // Prometheus monitoring config
    prometheus: {
      // Prometheus Operator ServiceMonitors
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        withEnabled(enabled): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { enabled: enabled } } } },
        withInterval(interval): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { interval: interval } } } },
        withJobLabel(jobLabel): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { jobLabel: jobLabel } } } },
        withMetricRelabelings(metricRelabelings): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        withRelabelings(relabelings): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
      },
      withNamespace(namespace): { 'frr-k8s'+: { prometheus+: { namespace: namespace } } },
      withRbacPrometheus(rbacPrometheus): { 'frr-k8s'+: { prometheus+: { rbacPrometheus: rbacPrometheus } } },
      withScrapeAnnotations(scrapeAnnotations): { 'frr-k8s'+: { prometheus+: { scrapeAnnotations: scrapeAnnotations } } },
      withSecureMetricsPort(secureMetricsPort): { 'frr-k8s'+: { prometheus+: { secureMetricsPort: secureMetricsPort } } },
      withServiceAccount(serviceAccount): { 'frr-k8s'+: { prometheus+: { serviceAccount: serviceAccount } } },
      // Prometheus Operator ServiceMonitors
      withServiceMonitor(serviceMonitor): { 'frr-k8s'+: { prometheus+: { serviceMonitor: serviceMonitor } } },
      // Prometheus Operator ServiceMonitors
      //
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { 'frr-k8s'+: { prometheus+: { serviceMonitor+: serviceMonitor } } },
    },
    // RBAC configuration
    rbac: {
      // Enable RBAC
      withCreate(create): { 'frr-k8s'+: { rbac+: { create: create } } },
    },
    // TLS configuration for all components
    tls: {
      // Comma-separated list of TLS cipher suites
      withCipherSuites(cipherSuites): { 'frr-k8s'+: { tls+: { cipherSuites: cipherSuites } } },
      // Comma-separated list of numeric CurveID values
      withCurvePreferences(curvePreferences): { 'frr-k8s'+: { tls+: { curvePreferences: curvePreferences } } },
      // Secret name for metrics TLS certificates. If empty, self-signed certs are auto-generated.
      withMetricsTLSSecret(metricsTLSSecret): { 'frr-k8s'+: { tls+: { metricsTLSSecret: metricsTLSSecret } } },
      // Minimum TLS version (VersionTLS12 or VersionTLS13)
      withMinVersion(minVersion): { 'frr-k8s'+: { tls+: { minVersion: minVersion } } },
    },
    // CRD configuration
    withCrds(crds): { 'frr-k8s'+: { crds: crds } },
    // CRD configuration
    //
    // **Note:** This function merges passed data with existing values
    withCrdsMixin(crds): { 'frr-k8s'+: { crds+: crds } },
    // FRR-K8s controller
    withFrrk8s(frrk8s): { 'frr-k8s'+: { frrk8s: frrk8s } },
    // FRR-K8s controller
    //
    // **Note:** This function merges passed data with existing values
    withFrrk8sMixin(frrk8s): { 'frr-k8s'+: { frrk8s+: frrk8s } },
    // Override fully qualified app name
    withFullnameOverride(fullnameOverride): { 'frr-k8s'+: { fullnameOverride: fullnameOverride } },
    // Secrets used for pulling images
    withImagePullSecrets(imagePullSecrets): { 'frr-k8s'+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets used for pulling images
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { 'frr-k8s'+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Override chart name
    withNameOverride(nameOverride): { 'frr-k8s'+: { nameOverride: nameOverride } },
    // Prometheus monitoring config
    withPrometheus(prometheus): { 'frr-k8s'+: { prometheus: prometheus } },
    // Prometheus monitoring config
    //
    // **Note:** This function merges passed data with existing values
    withPrometheusMixin(prometheus): { 'frr-k8s'+: { prometheus+: prometheus } },
    // RBAC configuration
    withRbac(rbac): { 'frr-k8s'+: { rbac: rbac } },
    // RBAC configuration
    //
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { 'frr-k8s'+: { rbac+: rbac } },
    // TLS configuration for all components
    withTls(tls): { 'frr-k8s'+: { tls: tls } },
    // TLS configuration for all components
    //
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { 'frr-k8s'+: { tls+: tls } },
  },
  // Helpers to construct a single item of `imagePullSecrets`.
  //
  // Secrets used for pulling images
  imagePullSecrets: {
    withName(name): { name: name },
  },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms the element whose `name` matches using transformFunc.
  mapImagePullSecretsByName(name, transformFunc): { imagePullSecrets: [if c.name == name then transformFunc(c) else c for c in super.imagePullSecrets] },
  // Prometheus monitoring config
  prometheus: {
    // Prometheus Operator PodMonitors
    podMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { prometheus+: { podMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { prometheus+: { podMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      withAdditionalMonitors(additionalMonitors): { prometheus+: { podMonitor+: { additionalMonitors: additionalMonitors } } },
      // **Note:** This function merges passed data with existing values
      withAdditionalMonitorsMixin(additionalMonitors): { prometheus+: { podMonitor+: { additionalMonitors+: additionalMonitors } } },
      withEnabled(enabled): { prometheus+: { podMonitor+: { enabled: enabled } } },
      withInterval(interval): { prometheus+: { podMonitor+: { interval: interval } } },
      withJobLabel(jobLabel): { prometheus+: { podMonitor+: { jobLabel: jobLabel } } },
      withMetricRelabelings(metricRelabelings): { prometheus+: { podMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { prometheus+: { podMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      withRelabelings(relabelings): { prometheus+: { podMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { prometheus+: { podMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      withTlsConfig(tlsConfig): { prometheus+: { podMonitor+: { tlsConfig: tlsConfig } } },
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { prometheus+: { podMonitor+: { tlsConfig+: tlsConfig } } },
    },
    // Prometheus Operator alertmanager alerts
    prometheusRule: {
      addressPoolExhausted: {
        withEnabled(enabled): { prometheus+: { prometheusRule+: { addressPoolExhausted+: { enabled: enabled } } } },
        withLabels(labels): { prometheus+: { prometheusRule+: { addressPoolExhausted+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { prometheus+: { prometheusRule+: { addressPoolExhausted+: { labels+: labels } } } },
      },
      addressPoolUsage: {
        // Transforms each element using the function f.
        mapThresholds(f): { prometheus+: { prometheusRule+: { addressPoolUsage+: { thresholds: std.map(f, super.thresholds) } } } },
        // Helpers to construct a single item of `thresholds`.
        thresholds: {
          withLabels(labels): { labels: labels },
          // **Note:** This function merges passed data with existing values
          withLabelsMixin(labels): { labels+: labels },
          withPercent(percent): { percent: percent },
        },
        withEnabled(enabled): { prometheus+: { prometheusRule+: { addressPoolUsage+: { enabled: enabled } } } },
        withThresholds(thresholds): { prometheus+: { prometheusRule+: { addressPoolUsage+: { thresholds: if std.isArray(v=thresholds) then thresholds else [thresholds] } } } },
        // **Note:** This function appends passed data to existing values
        withThresholdsMixin(thresholds): { prometheus+: { prometheusRule+: { addressPoolUsage+: { thresholds+: if std.isArray(v=thresholds) then thresholds else [thresholds] } } } },
      },
      bgpSessionDown: {
        withEnabled(enabled): { prometheus+: { prometheusRule+: { bgpSessionDown+: { enabled: enabled } } } },
        withLabels(labels): { prometheus+: { prometheusRule+: { bgpSessionDown+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { prometheus+: { prometheusRule+: { bgpSessionDown+: { labels+: labels } } } },
      },
      configNotLoaded: {
        withEnabled(enabled): { prometheus+: { prometheusRule+: { configNotLoaded+: { enabled: enabled } } } },
        withLabels(labels): { prometheus+: { prometheusRule+: { configNotLoaded+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { prometheus+: { prometheusRule+: { configNotLoaded+: { labels+: labels } } } },
      },
      // Transforms each element using the function f.
      mapExtraAlerts(f): { prometheus+: { prometheusRule+: { extraAlerts: std.map(f, super.extraAlerts) } } },
      staleConfig: {
        withEnabled(enabled): { prometheus+: { prometheusRule+: { staleConfig+: { enabled: enabled } } } },
        withLabels(labels): { prometheus+: { prometheusRule+: { staleConfig+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { prometheus+: { prometheusRule+: { staleConfig+: { labels+: labels } } } },
      },
      withAdditionalMonitors(additionalMonitors): { prometheus+: { prometheusRule+: { additionalMonitors: additionalMonitors } } },
      // **Note:** This function merges passed data with existing values
      withAdditionalMonitorsMixin(additionalMonitors): { prometheus+: { prometheusRule+: { additionalMonitors+: additionalMonitors } } },
      withAddressPoolExhausted(addressPoolExhausted): { prometheus+: { prometheusRule+: { addressPoolExhausted: addressPoolExhausted } } },
      // **Note:** This function merges passed data with existing values
      withAddressPoolExhaustedMixin(addressPoolExhausted): { prometheus+: { prometheusRule+: { addressPoolExhausted+: addressPoolExhausted } } },
      withAddressPoolUsage(addressPoolUsage): { prometheus+: { prometheusRule+: { addressPoolUsage: addressPoolUsage } } },
      // **Note:** This function merges passed data with existing values
      withAddressPoolUsageMixin(addressPoolUsage): { prometheus+: { prometheusRule+: { addressPoolUsage+: addressPoolUsage } } },
      withBgpSessionDown(bgpSessionDown): { prometheus+: { prometheusRule+: { bgpSessionDown: bgpSessionDown } } },
      // **Note:** This function merges passed data with existing values
      withBgpSessionDownMixin(bgpSessionDown): { prometheus+: { prometheusRule+: { bgpSessionDown+: bgpSessionDown } } },
      withConfigNotLoaded(configNotLoaded): { prometheus+: { prometheusRule+: { configNotLoaded: configNotLoaded } } },
      // **Note:** This function merges passed data with existing values
      withConfigNotLoadedMixin(configNotLoaded): { prometheus+: { prometheusRule+: { configNotLoaded+: configNotLoaded } } },
      withEnabled(enabled): { prometheus+: { prometheusRule+: { enabled: enabled } } },
      withExtraAlerts(extraAlerts): { prometheus+: { prometheusRule+: { extraAlerts: if std.isArray(v=extraAlerts) then extraAlerts else [extraAlerts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraAlertsMixin(extraAlerts): { prometheus+: { prometheusRule+: { extraAlerts+: if std.isArray(v=extraAlerts) then extraAlerts else [extraAlerts] } } },
      withStaleConfig(staleConfig): { prometheus+: { prometheusRule+: { staleConfig: staleConfig } } },
      // **Note:** This function merges passed data with existing values
      withStaleConfigMixin(staleConfig): { prometheus+: { prometheusRule+: { staleConfig+: staleConfig } } },
    },
    // Prometheus Operator ServiceMonitors
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { prometheus+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { prometheus+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      withEnabled(enabled): { prometheus+: { serviceMonitor+: { enabled: enabled } } },
      withInterval(interval): { prometheus+: { serviceMonitor+: { interval: interval } } },
      withJobLabel(jobLabel): { prometheus+: { serviceMonitor+: { jobLabel: jobLabel } } },
      withMetricRelabelings(metricRelabelings): { prometheus+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { prometheus+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      withRelabelings(relabelings): { prometheus+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { prometheus+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
    },
    withMetricsPort(metricsPort): { prometheus+: { metricsPort: metricsPort } },
    withNamespace(namespace): { prometheus+: { namespace: namespace } },
    // Prometheus Operator PodMonitors
    withPodMonitor(podMonitor): { prometheus+: { podMonitor: podMonitor } },
    // Prometheus Operator PodMonitors
    //
    // **Note:** This function merges passed data with existing values
    withPodMonitorMixin(podMonitor): { prometheus+: { podMonitor+: podMonitor } },
    // Prometheus Operator alertmanager alerts
    withPrometheusRule(prometheusRule): { prometheus+: { prometheusRule: prometheusRule } },
    // Prometheus Operator alertmanager alerts
    //
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { prometheus+: { prometheusRule+: prometheusRule } },
    withRbacPrometheus(rbacPrometheus): { prometheus+: { rbacPrometheus: rbacPrometheus } },
    withScrapeAnnotations(scrapeAnnotations): { prometheus+: { scrapeAnnotations: scrapeAnnotations } },
    withSecureMetricsPort(secureMetricsPort): { prometheus+: { secureMetricsPort: secureMetricsPort } },
    withServiceAccount(serviceAccount): { prometheus+: { serviceAccount: serviceAccount } },
    // Prometheus Operator ServiceMonitors
    withServiceMonitor(serviceMonitor): { prometheus+: { serviceMonitor: serviceMonitor } },
    // Prometheus Operator ServiceMonitors
    //
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { prometheus+: { serviceMonitor+: serviceMonitor } },
  },
  // RBAC configuration
  rbac: {
    // Enable RBAC
    withCreate(create): { rbac+: { create: create } },
  },
  // MetalLB Speaker
  speaker: {
    excludeInterfaces: {
      withEnabled(enabled): { speaker+: { excludeInterfaces+: { enabled: enabled } } },
    },
    // Install FRR container in speaker deployment
    frr: {
      image: {
        // Allowed values: `"Always"`, `"IfNotPresent"`, `"Never"`
        withPullPolicy(pullPolicy): { speaker+: { frr+: { image+: { pullPolicy: pullPolicy } } } },
        withRepository(repository): { speaker+: { frr+: { image+: { repository: repository } } } },
        withTag(tag): { speaker+: { frr+: { image+: { tag: tag } } } },
      },
      withDockerStartPath(dockerStartPath): { speaker+: { frr+: { dockerStartPath: dockerStartPath } } },
      withEnabled(enabled): { speaker+: { frr+: { enabled: enabled } } },
      withImage(image): { speaker+: { frr+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { speaker+: { frr+: { image+: image } } },
      withMetricsPort(metricsPort): { speaker+: { frr+: { metricsPort: metricsPort } } },
      withResources(resources): { speaker+: { frr+: { 'resources:': resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { speaker+: { frr+: { 'resources:'+: resources } } },
      withSecureMetricsPort(secureMetricsPort): { speaker+: { frr+: { secureMetricsPort: secureMetricsPort } } },
      withSecurityContext(securityContext): { speaker+: { frr+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { speaker+: { frr+: { securityContext+: securityContext } } },
      withTiniPath(tiniPath): { speaker+: { frr+: { tiniPath: tiniPath } } },
    },
    frrMetrics: {
      withResources(resources): { speaker+: { frrMetrics+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { speaker+: { frrMetrics+: { resources+: resources } } },
    },
    image: {
      // Allowed values: `"Always"`, `"IfNotPresent"`, `"Never"`
      withPullPolicy(pullPolicy): { speaker+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { speaker+: { image+: { repository: repository } } },
      withTag(tag): { speaker+: { image+: { tag: tag } } },
    },
    initContainers: {
      cpFrrFiles: {
        withResources(resources): { speaker+: { initContainers+: { cpFrrFiles+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { speaker+: { initContainers+: { cpFrrFiles+: { resources+: resources } } } },
      },
      cpMetrics: {
        withResources(resources): { speaker+: { initContainers+: { cpMetrics+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { speaker+: { initContainers+: { cpMetrics+: { resources+: resources } } } },
      },
      cpReloader: {
        withResources(resources): { speaker+: { initContainers+: { cpReloader+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { speaker+: { initContainers+: { cpReloader+: { resources+: resources } } } },
      },
      withCpFrrFiles(cpFrrFiles): { speaker+: { initContainers+: { cpFrrFiles: cpFrrFiles } } },
      // **Note:** This function merges passed data with existing values
      withCpFrrFilesMixin(cpFrrFiles): { speaker+: { initContainers+: { cpFrrFiles+: cpFrrFiles } } },
      withCpMetrics(cpMetrics): { speaker+: { initContainers+: { cpMetrics: cpMetrics } } },
      // **Note:** This function merges passed data with existing values
      withCpMetricsMixin(cpMetrics): { speaker+: { initContainers+: { cpMetrics+: cpMetrics } } },
      withCpReloader(cpReloader): { speaker+: { initContainers+: { cpReloader: cpReloader } } },
      // **Note:** This function merges passed data with existing values
      withCpReloaderMixin(cpReloader): { speaker+: { initContainers+: { cpReloader+: cpReloader } } },
    },
    livenessProbe: {
      withEnabled(enabled): { speaker+: { livenessProbe+: { enabled: enabled } } },
      withFailureThreshold(failureThreshold): { speaker+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { speaker+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { speaker+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { speaker+: { livenessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { speaker+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraContainers(f): { speaker+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { speaker+: { tolerations: std.map(f, super.tolerations) } },
    memberlist: {
      withEnabled(enabled): { speaker+: { memberlist+: { enabled: enabled } } },
      withMlBindAddrOverride(mlBindAddrOverride): { speaker+: { memberlist+: { mlBindAddrOverride: mlBindAddrOverride } } },
      withMlBindPort(mlBindPort): { speaker+: { memberlist+: { mlBindPort: mlBindPort } } },
      withMlSecretKeyPath(mlSecretKeyPath): { speaker+: { memberlist+: { mlSecretKeyPath: mlSecretKeyPath } } },
    },
    readinessProbe: {
      withEnabled(enabled): { speaker+: { readinessProbe+: { enabled: enabled } } },
      withFailureThreshold(failureThreshold): { speaker+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { speaker+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { speaker+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { speaker+: { readinessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { speaker+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    reloader: {
      withResources(resources): { speaker+: { reloader+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { speaker+: { reloader+: { resources+: resources } } },
    },
    serviceAccount: {
      withAnnotations(annotations): { speaker+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { speaker+: { serviceAccount+: { annotations+: annotations } } },
      withCreate(create): { speaker+: { serviceAccount+: { create: create } } },
      withName(name): { speaker+: { serviceAccount+: { name: name } } },
    },
    updateStrategy: {
      withType(type): { speaker+: { updateStrategy+: { type: type } } },
    },
    withAffinity(affinity): { speaker+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { speaker+: { affinity+: affinity } },
    withBgpDebounceTimeout(bgpDebounceTimeout): { speaker+: { bgpDebounceTimeout: bgpDebounceTimeout } },
    withCommand(command): { speaker+: { command: command } },
    withEnabled(enabled): { speaker+: { enabled: enabled } },
    withExcludeInterfaces(excludeInterfaces): { speaker+: { excludeInterfaces: excludeInterfaces } },
    // **Note:** This function merges passed data with existing values
    withExcludeInterfacesMixin(excludeInterfaces): { speaker+: { excludeInterfaces+: excludeInterfaces } },
    withExtraContainers(extraContainers): { speaker+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { speaker+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Install FRR container in speaker deployment
    withFrr(frr): { speaker+: { frr: frr } },
    withFrrMetrics(frrMetrics): { speaker+: { frrMetrics: frrMetrics } },
    // **Note:** This function merges passed data with existing values
    withFrrMetricsMixin(frrMetrics): { speaker+: { frrMetrics+: frrMetrics } },
    // Install FRR container in speaker deployment
    //
    // **Note:** This function merges passed data with existing values
    withFrrMixin(frr): { speaker+: { frr+: frr } },
    withIgnoreExcludeLB(ignoreExcludeLB): { speaker+: { ignoreExcludeLB: ignoreExcludeLB } },
    withImage(image): { speaker+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { speaker+: { image+: image } },
    withInitContainers(initContainers): { speaker+: { initContainers: initContainers } },
    // **Note:** This function merges passed data with existing values
    withInitContainersMixin(initContainers): { speaker+: { initContainers+: initContainers } },
    withLivenessProbe(livenessProbe): { speaker+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { speaker+: { livenessProbe+: livenessProbe } },
    // Allowed values: `"all"`, `"debug"`, `"info"`, `"warn"`, `"error"`, `"none"`
    withLogLevel(logLevel): { speaker+: { logLevel: logLevel } },
    withMemberlist(memberlist): { speaker+: { memberlist: memberlist } },
    // **Note:** This function merges passed data with existing values
    withMemberlistMixin(memberlist): { speaker+: { memberlist+: memberlist } },
    withNodeSelector(nodeSelector): { speaker+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { speaker+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { speaker+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { speaker+: { podAnnotations+: podAnnotations } },
    withPriorityClassName(priorityClassName): { speaker+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { speaker+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { speaker+: { readinessProbe+: readinessProbe } },
    withReloader(reloader): { speaker+: { reloader: reloader } },
    // **Note:** This function merges passed data with existing values
    withReloaderMixin(reloader): { speaker+: { reloader+: reloader } },
    withResources(resources): { speaker+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { speaker+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { speaker+: { revisionHistoryLimit: revisionHistoryLimit } },
    withRuntimeClassName(runtimeClassName): { speaker+: { runtimeClassName: runtimeClassName } },
    withSecretName(secretName): { speaker+: { secretName: secretName } },
    withSecurityContext(securityContext): { speaker+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { speaker+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { speaker+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { speaker+: { serviceAccount+: serviceAccount } },
    withTolerateMaster(tolerateMaster): { speaker+: { tolerateMaster: tolerateMaster } },
    withTolerations(tolerations): { speaker+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { speaker+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withUpdateStrategy(updateStrategy): { speaker+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { speaker+: { updateStrategy+: updateStrategy } },
  },
  // MetalLB configuration
  withConfigInLine(configInLine): { configInLine: configInLine },
  // MetalLB configuration
  //
  // **Note:** This function merges passed data with existing values
  withConfigInLineMixin(configInLine): { configInLine+: configInLine },
  // MetalLB Controller
  withController(controller): { controller: controller },
  // MetalLB Controller
  //
  // **Note:** This function merges passed data with existing values
  withControllerMixin(controller): { controller+: controller },
  // CRD configuration
  withCrds(crds): { crds: crds },
  // CRD configuration
  //
  // **Note:** This function merges passed data with existing values
  withCrdsMixin(crds): { crds+: crds },
  // Values
  withFrrK8s(frrK8s): { 'frr-k8s': frrK8s },
  // Values
  //
  // **Note:** This function merges passed data with existing values
  withFrrK8sMixin(frrK8s): { 'frr-k8s'+: frrK8s },
  // Override fully qualified app name
  withFullNameOverride(fullNameOverride): { fullNameOverride: fullNameOverride },
  // Secrets used for pulling images
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Secrets used for pulling images
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withLoadBalancerClass(loadBalancerClass): { loadBalancerClass: loadBalancerClass },
  // Override chart name
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Prometheus monitoring config
  withPrometheus(prometheus): { prometheus: prometheus },
  // Prometheus monitoring config
  //
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  // RBAC configuration
  withRbac(rbac): { rbac: rbac },
  // RBAC configuration
  //
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  // MetalLB Speaker
  withSpeaker(speaker): { speaker: speaker },
  // MetalLB Speaker
  //
  // **Note:** This function merges passed data with existing values
  withSpeakerMixin(speaker): { speaker+: speaker },
}
