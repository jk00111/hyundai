package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar06Service;
import iit.hdLims.ar.vo.Ar06VO;
import iit.hdLims.cm.service.Cm01Service;
import iit.hdLims.util.CommonUtil;

import java.util.HashMap;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ar06Controller {
	@Autowired
	private Cm01Service Cm01Service;
	
	@Autowired
	private Ar06Service ar06Service;
	
	/**
	 * 수수료관리 화면 이동
	 * @return "/ar/ar06"
	 * @exception Exception
	 */
    @RequestMapping(value="ar/ar0601M.lims")
    public String ar06(HttpServletRequest request, Model model, HashMap<String, Object> map) throws Exception {
    	EgovMap egovMap = new EgovMap();
		model.addAttribute("itmGrpLst", Cm01Service.selectListItmGrp(egovMap));
        return "/ar/ar0601M";
    }
    
    /**
	 * 항목수수료 저장
	 *
	 * @param Ar06VO
	 * @return List<Ar06VO>
	 * @throws Exception
	 * @retrun List<Ar06VO>
	 */
	@RequestMapping(value="ar/itmFeeSave.lims", method=RequestMethod.POST)
	@ResponseBody
	public int itmFeeSave(HttpServletRequest request,@RequestBody Ar06VO ar06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(ar06VO);
		return ar06Service.itmFeeSave(egovMap);
	}
}
