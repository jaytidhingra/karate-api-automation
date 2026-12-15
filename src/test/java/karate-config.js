function fn() {

    var env = karate.env;

    karate.log('karate.env system property was:', env);

    if (!env) {
        throw new Error('****** karate.env must be set ******');
    }

    karate.configure('logPrettyRequest', true);
    karate.configure('logPrettyResponse', true);

    var config = karate.read('classpath:test-config/common.yaml');

    return config;
}