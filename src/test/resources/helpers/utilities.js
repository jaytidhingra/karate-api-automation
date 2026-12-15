function fn() {

    return {

    //Remove keys marked as "remove" from payload
            removeMarkedKeys: function (obj) {

                if (Array.isArray(obj)) {

                    return obj
                        .map(item => this.removeMarkedKeys(item))
                        .filter(item => item !== "remove");

                } else if (typeof obj === "object" && obj !== null) {

                    let result = {};

                    for (let key in obj) {

                        let value = this.removeMarkedKeys(obj[key]);

                        if (value !== "remove") {
                            result[key] = value;
                        }
                    }

                    return result;

                } else {

                    return obj;
                }
            }
    }
}