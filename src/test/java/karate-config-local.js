function fn() {

    karate.configure('ssl', true);

    var config = karate.read('classpath:test-config/local.yaml');

    return config;
}