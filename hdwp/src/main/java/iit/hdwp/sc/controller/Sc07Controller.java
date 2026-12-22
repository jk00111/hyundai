package iit.hdwp.sc.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.sc.service.Sc07Service;
import iit.hdwp.sc.vo.Sc07VO;
import iit.hdwp.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;


@Controller
public class Sc07Controller {
	@Autowired
	private Sc07Service sc07Service;

    @RequestMapping("sc/sc07.hdwp")
    public String sc07() throws Exception {
        return "/sc/sc0701T";
    }

    //집계
    @RequestMapping("sc/scAtrCount.hdwp")
 	@ResponseBody
 	public List<Sc07VO> scAtrCount(HttpServletRequest request, Sc07VO sc07VO) throws Exception {
 		EgovMap egovMap = CommonUtil.voToEgovMap(sc07VO);
 		return sc07Service.scAtrCount(egovMap);
 	}
}
