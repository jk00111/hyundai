package iit.hdwp.ar.controller;

import iit.hdwp.ar.service.Ar01Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class Ar01Controller {

	@Autowired
    private Ar01Service ar01Service;

    /**
	 * 가접수 화면
	 * @return "/ap/ap0101m"
	 * @exception Exception
	 */
    @RequestMapping(value="/ar0101S.hdwp")
    public String apprSuspense() throws Exception {
        return "/ar/ar0101S";
    }

}
