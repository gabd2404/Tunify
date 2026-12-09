// import 'bootstrap/dist/js/bootstrap.min.js'
import './custom/plugins/popper.min.js'
import './custom/plugins/simplebar.min.js'
import './custom/fonts/custom-font.js'
import './custom/pcoded.js'
import Swal from 'sweetalert2'

function setSwal(title, plot, msgType) 
{
    switch(msgType) {
        case "success":
            openSwal(title, plot, "success")
            break;
        
        case "warning":
            openSwal(title, plot, "warning")
            break;
        
        case "error":
            openSwal(title, plot, "error")
            break;
        
        case "info":
            openSwal(title, plot, "info")
            break;
        
        case "question":
            openSwal(title, plot, "question")
            break;

    }
}

function openSwal(title, plot, icon)
{
    Swal.fire({
        title: title,
        text: plot,
        icon: icon
    });
}