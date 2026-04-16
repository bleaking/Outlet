/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/ClientSide/javascript.js to edit this template
 */

let asynData = function (id, sid) {
    alert("phass gaya");
    /*
     const node=document.getElementById(id);
     const btn=document.createElement("button");
     btn.innerText="hello";
     node.appendChild(btn);
     */
    let fdata = document.getElementById(id).value;
    //alert("*");
    let sfield = document.getElementById(sid);
    //alert("**");
    let xhr = new XMLHttpRequest();
    //alert("***");
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            //alert("****");
            if ((xhr.status >= 200 && xhr.status < 300) || xhr.status === 304) {
                alert(xhr.responseText);
                sfield.innerHTML = xhr.responseText;
                let Jsun = JSON.parse(xhr.responseText);
                //alert(Jsun.branches[2]);
            } else {
                alert("Request is unsuccessful");
            }
        }
    };
    xhr.open("get", "http://localhost:8080/outlet/controller/checkmail?email=" + fdata, true);
    xhr.send(null);
};

let fetch = function (sid) {
    let node = document.getElementById(sid);
    // node.innerHTML=""; cleanes everything inside the tag.
    node.innerHTML = "";
    let i = 0;
    let xhr = new XMLHttpRequest();
    console.log("haan ji");
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            if ((xhr.status >= 200 && xhr.status < 300) || xhr.status === 304) {

                //console.log(xhr.responseText);
                let jsun = JSON.parse(xhr.responseText);
                //console.log(jsun.categories.length);
                //console.log(jsun.categories[1])
                while (i < jsun.categories.length) {
                    //let a = document.createElement("a");
                    let opt = document.createElement("option");
                    opt.textContent = jsun.categories[i];
                    opt.value = jsun.categories[i];
                    //a.href = "#";
                    node.appendChild(opt);
                    i++;
                }
                //console.log(jsun.categories[1]);
                // console.log(xhr.responseText);
            }
        }
    };
    xhr.open("get", "http://localhost:8080/outlet/controller/CF", true);
    xhr.send(null);
};

let fetchSub = function (sid, cid) {
    let node = document.getElementById(cid);
    let node2 = document.getElementById(sid);
    let category = node.value;
    node2.innerHTML = "";
    let xhr = new XMLHttpRequest();
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            if ((xhr.status >= 200 && xhr.status < 300) || xhr.status === 304) {
//                console.log("*");
//                console.log(xhr.responseText);
//              
                //console.log("*");
                //console.log(xhr.responseText);
                let jsun = JSON.parse(xhr.responseText);
                //console.log(jsun);
                for (let i = 0; i < jsun.sub.length; i++) {
                    let opt = document.createElement("option");
                    opt.textContent = jsun.sub[i];
                    opt.value = jsun.sub[i];
                    node2.appendChild(opt);
                }
            }
        }
    };
    xhr.open("get", "http://localhost:8080/outlet/controller/SCF?category=" + encodeURIComponent(category), true);
    xhr.send(null);

};