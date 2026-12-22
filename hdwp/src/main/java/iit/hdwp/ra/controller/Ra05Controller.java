package iit.hdwp.ra.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.ra.service.Ra05Service;
import iit.hdwp.ra.vo.Ra05VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ra05Controller {
	@Autowired
	private Ra05Service ra05Service;

	/**
	 * 분석결과조회 화면
	 * @return "/ra/ra0301M"
	 * @exception Exception
	 */
    @RequestMapping(value="ra/ra0501M.hdwp")
    public String resultSearch(Model model, Ra05VO ra05VO) throws Exception {
    	model.addAttribute("ra05VO", ra05VO);
        return "/ra/ra0501M";

    }

    @RequestMapping("ra/totalSelect.hdwp")
 	@ResponseBody
 	public List<Ra05VO> totalSelect(HttpServletRequest request, Ra05VO ra05VO) throws Exception {

 		EgovMap egovMap = CommonUtil.voToEgovMap(ra05VO);
 		return ra05Service.totalSelect(egovMap);
 	}

}
