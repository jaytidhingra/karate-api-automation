function fn() {

    karate.configure('ssl', true);

    var config = karate.read('classpath:test-config/qa.yaml');

    return config;
}