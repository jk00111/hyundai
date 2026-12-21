package iit.hdLims.ar.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.ar.service.Ar16Service;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;



@Controller
public class Ar16Controller {

	@Autowired
	private Ar16Service ar16Service;

	@RequestMapping("/ar/ar1601M.lims")
	public String ar1601M() throws Exception {
		return "ar/ar1601M";
	}

   @RequestMapping("ar/totalSelect.lims")
	@ResponseBody
	public List<ArItmVO> totalSelect(HttpServletRequest request, ArItmVO arItmVo) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(arItmVo);
		return ar16Service.totalSelect(egovMap);
	}

   @RequestMapping(value = "ar/ar16SmpBarcode.lims", method=RequestMethod.POST)
 	@ResponseBody
 	public List<ArItmVO> ar16SmpBarcode(HttpServletRequest request,@RequestBody ArItmVO arItmVo) throws Exception {

 		EgovMap egovMap = CommonUtil.voToEgovMap(arItmVo);
 		return ar16Service.ar16SmpBarcode(egovMap);
 	}

}
