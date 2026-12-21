package iit.hdLims.ar.controller;

import java.util.List;

import iit.hdLims.ar.service.Ar08Service;
import iit.hdLims.ar.vo.Ar08VO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.util.CommonUtil;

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
public class Ar08Controller {

	@Autowired
	private Ar08Service ar08Service;

	/**
	 * 시료폐기관리 화면 이동
	 */
    @RequestMapping("ar/ar0801M.lims")
    public String ar08(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {

        return "/ar/ar0801M";
    }

    /**
	 * 시료목록 조회
	 */
    @RequestMapping("ar/selectListSmpDsus.lims")
	@ResponseBody
	public List<Ar08VO> selectListSmpDsus(HttpServletRequest request, Ar08VO ar08VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(ar08VO);
		return ar08Service.selectListSmpDsus(egovMap);
	}

    /**
	 * 바코드로 조회
	 */
    @RequestMapping(value="ar/smpBarcode.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ar08VO> smpBarcode(HttpServletRequest request,@RequestBody Ar08VO ar08VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(ar08VO);
		return ar08Service.smpBarcode(egovMap);
	}

	 /**
	 * 폐기 저장
	 *
	 */
	@RequestMapping(value="ar/arSmpDsusSave.lims", method=RequestMethod.POST)
	@ResponseBody
	public int arSmpDsusSave(HttpServletRequest request,@RequestBody Ar08VO ar08VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(ar08VO);
		return ar08Service.arSmpDsusSave(egovMap);
	}
}
