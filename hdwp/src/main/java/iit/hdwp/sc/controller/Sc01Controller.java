package iit.hdwp.sc.controller;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.net.URLEncoder;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import iit.hdwp.cm.controller.Cm02Controller;
import iit.hdwp.sc.service.Sc01Service;
import iit.hdwp.sc.vo.Sc01ImgVO;
import iit.hdwp.sc.vo.Sc01VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.egov.EgovBasicLogger;
import iit.hdwp.util.egov.EgovProperties;
import iit.hdwp.util.egov.EgovResourceCloseHelper;
import iit.hdwp.util.egov.EgovWebUtil;
import iit.hdwp.util.egov.file.EgovFormBasedFileUtil;

import org.apache.commons.io.FilenameUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sc01Controller {
	@Autowired
	private Sc01Service sc01Service;

	private static final Logger LOGGER = LoggerFactory.getLogger(Cm02Controller.class);

	/**
	 * 체크리스트 조회 화면 이동(브랜드별)
	 * @return "/sc/sc0101M"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0101M.hdwp")
    public String sc0101M(Model model, Sc01VO sc01VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
    	model.addAttribute("sc01VO", sc01VO);
        return "/sc/sc0101M";
    }
	/**
	 * 체크리스트 조회 화면 이동(협력사별)
	 * @return "/sc/sc0102M"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0102M.hdwp")
    public String sc0102M(Model model, Sc01VO sc01VO) throws Exception {
    	model.addAttribute("sc01VO", sc01VO);
        return "/sc/sc0102M";
    }

    /**
	 * 체크리스트 등록 화면 이동(브랜드별)
	 * @return "/sc/sc0101I"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0101I.hdwp")
    public String sc0101I(HttpServletRequest request, Model model, Sc01VO sc01VO) throws Exception {
    	//디테일 data 찾아올것
    	if("detail".equals(sc01VO.getSaveType())) {
    		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
    		sc01VO = sc01Service.selectCheckListDetail(egovMap);

    		//조회조건 다시 가져올것
    		sc01VO.setsChekDt1(egovMap.get("sChekDt1")!=null?egovMap.get("sChekDt1").toString():"");
    		sc01VO.setsChekDt2(egovMap.get("sChekDt2")!=null?egovMap.get("sChekDt2").toString():"");
    		sc01VO.setsBrofc(egovMap.get("sBrofc")!=null?egovMap.get("sBrofc").toString():"");
    		sc01VO.setsBrandNm(egovMap.get("sBrandNm")!=null?egovMap.get("sBrandNm").toString():"");
    		sc01VO.setsChekTyCd(egovMap.get("sChekTyCd")!=null?egovMap.get("sChekTyCd").toString():"");
    	}
    	model.addAttribute("sc01VO", sc01VO);
        return "/sc/sc0101I";
    }
    /**
	 * 체크리스트 등록 화면 이동(협력사별)
	 * @return "/sc/sc0102I"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0102I.hdwp")
    public String sc0102I(HttpServletRequest request, Model model, Sc01VO sc01VO) throws Exception {
    	//디테일 data 찾아올것
    	if("detail".equals(sc01VO.getSaveType())) {
    		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
    		sc01VO = sc01Service.selectCheckListDetail(egovMap);
    	}
    	model.addAttribute("sc01VO", sc01VO);
        return "/sc/sc0102I";
    }
    /**
   	 * 체크리스트 점검유형 코드 콤보 조회
   	 *
   	 * @param Sc01VO
   	 * @return List<Sc01VO>
   	 * @throws Exception
   	 * @retrun List<Sc01VO>
   	 */
   	@RequestMapping("sc/selectChekTyCdCombo.hdwp")
   	@ResponseBody
   	public List<Sc01VO> selectChekTyCdCombo(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.selectChekTyCdCombo(egovMap);
   	}

   	@RequestMapping("sc/babyselectChekTyCdCombo.hdwp")
   	@ResponseBody
   	public List<Sc01VO> babyselectChekTyCdCombo(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.babyselectChekTyCdCombo(egovMap);
   	}

   	@RequestMapping("sc/nobabyselectChekTyCdCombo.hdwp")
   	@ResponseBody
   	public List<Sc01VO> nobabyselectChekTyCdCombo(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.nobabyselectChekTyCdCombo(egovMap);
   	}

   	@RequestMapping("sc/getItemNumBychekTyCd.hdwp")
   	@ResponseBody
   	public List<Sc01VO> getItemNumBychekTyCd(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.getItemNumBychekTyCd(egovMap);
   	}


   	/**
   	 * 체크리스트 항목 조회 (점검유형에 따른)
   	 *
   	 * @param Sc01VO
   	 * @return List<Sc01VO>
   	 * @throws Exception
   	 * @retrun List<Sc01VO>
   	 */
   	@RequestMapping(value="sc/selectCheckListItems.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public List<Sc01VO> selectCheckListItems(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.selectCheckListItems(egovMap);
   	}
   	/**
   	 * 체크리스트 각 스코어 콤보 한번에 조회
   	 *
   	 * @param Sc01VO
   	 * @return List<Sc01VO>
   	 * @throws Exception
   	 * @retrun List<Sc01VO>
   	 */
   	@RequestMapping("sc/selectChekItmScoreCombo.hdwp")
   	@ResponseBody
   	public List<Sc01VO> selectChekItmScoreCombo(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.selectChekItmScoreCombo(egovMap);
   	}
   	/**
	 * 이미지 첨부 팝업
	 * @return "/sm/pop/sm0502P"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0101P.hdwp")
    public String sc0101P(HttpServletRequest request, Model model, Sc01ImgVO sc01ImgVO) throws Exception {
    	return "/sc/pop/sc0101P";
    }
    /**
	 * 체크리스트 파일관리 팝업 페이지
	 *
	 * @return Sc01ImgVO
	 * @throws Exception
	 */
	@RequestMapping("sc/chekLstFileUpload.hdwp")
	@ResponseBody
	public Sc01ImgVO chekLstFileUpload(HttpServletRequest request, Model model, Sc01ImgVO sc01ImgVO) {
		try {
			sc01ImgVO = sc01Service.chekLstFileUpload(sc01ImgVO);

		} catch (Exception e) {
			e.printStackTrace();
		}

		return sc01ImgVO;
	}
	/**
	 * 체크리스트 파일관리 다운로드
	 *
	 * @throws Exception
	 */
	@RequestMapping("sc/chekLstDownLoadFile.hdwp")
	public void chekLstDownLoadFile(HttpServletRequest request, HttpServletResponse response, Model model, Sc01ImgVO sc01ImgVO) throws Exception{
		if(sc01ImgVO != null){
			String stordFilePath = EgovProperties.getProperty("Globals.wizFileStorePath");
			String fileFullPath = "";
			if(sc01ImgVO.getChekImgSaveFileNm() != null && !"".equals(sc01ImgVO.getChekImgSaveFileNm())){
				fileFullPath= (stordFilePath + sc01ImgVO.getChekImgPathNm() + sc01ImgVO.getChekImgSaveFileNm());
			}else{
				EgovMap map = CommonUtil.voToEgovMap(sc01ImgVO);
				sc01ImgVO = sc01Service.selectChekLstFile(map);
				fileFullPath = (stordFilePath + sc01ImgVO.getChekImgPathNm() + sc01ImgVO.getChekImgSaveFileNm());
				sc01ImgVO.setFileNm(sc01ImgVO.getFileNm());
			}
			File uFile = new File(EgovWebUtil.filePathBlackList(fileFullPath));
			boolean fileCheck = true;
			if (!uFile.exists()) {
				fileCheck = false;
			}

			if (!uFile.isFile()) {
				fileCheck = false;
			}

			long fSize = uFile.length();
			String mimetype = "application/octet-stream";
			response.setContentType(mimetype);

			if(fileCheck && fSize > 0){
				setDisposition(sc01ImgVO.getChekImgOgnFileNm(), request, response);
				BufferedInputStream in = null;
				BufferedOutputStream out = null;

				try {
					in = new BufferedInputStream(new FileInputStream(uFile));
					out = new BufferedOutputStream(response.getOutputStream());

					FileCopyUtils.copy(in, out);
					out.flush();
				} catch (IOException ex) {
					// 다음 Exception 무시 처리
					// Connection reset by peer: socket write error
					EgovBasicLogger.ignore("IO Exception", ex);
				} finally {
					EgovResourceCloseHelper.close(in, out);
				}

			}else{
				setDisposition("empty.jpg", request, response);
			}

		}
	}
	/**
	 * Disposition 지정하기.
	 *
	 * @param filename
	 * @param request
	 * @param response
	 * @throws Exception
	 */
	private void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) throws Exception {
		String browser = getBrowser(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("MSIE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Trident")) { // IE11 문자열 깨짐 방지
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();
			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);
				if (c > '~') {
					sb.append(URLEncoder.encode("" + c, "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();
		} else {
			throw new IOException("Not supported browser");
		}
		response.setHeader("Content-Disposition", dispositionPrefix + encodedFilename);

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
	/**
	 * 브라우저 구분 얻기.
	 *
	 * @param request
	 * @return String
	 */
	private String getBrowser(HttpServletRequest request) {
		String header = request.getHeader("User-Agent");
		if (header.indexOf("MSIE") > -1) {
			return "MSIE";
		} else if (header.indexOf("Trident") > -1) { // IE11 문자열 깨짐 방지
			return "Trident";
		} else if (header.indexOf("Chrome") > -1) {
			return "Chrome";
		} else if (header.indexOf("Opera") > -1) {
			return "Opera";
		}
		return "Firefox";
	}
	/**
	 * 체크리스트 파일관리 파일삭제
	 *
	 * @return int
	 * @throws Exception
	 */
	@RequestMapping("sc/chekLstDeleteFile.hdwp")
	public int chekLstDeleteFile(Model model, Sc01ImgVO sc01ImgVO) {
		int value = 0;
		try {
			EgovMap egovMap = CommonUtil.voToEgovMap(sc01ImgVO);
			//해당 이미지 정보 조회
			sc01ImgVO = sc01Service.selectChekLstFile(egovMap);
			value = sc01Service.deleteChekLstFile(sc01ImgVO);
		} catch (Throwable e) {
			e.printStackTrace();
		}
		return value;
	}
	/**
     * 첨부된 이미지에 대한 미리보기 기능을 제공한다.
     *
     * @param response
     * @throws Exception
     */
	@RequestMapping("sc/chekLstImgView.hdwp")
	public void chekLstImgView(HttpServletResponse response, Model model, Sc01ImgVO sc01ImgVO) throws Exception {
		/** 파일 조회 */
		EgovMap map = CommonUtil.voToEgovMap(sc01ImgVO);
		if(sc01ImgVO.getChekImgSaveFileNm() == null || "".equals(sc01ImgVO.getChekImgSaveFileNm())) {
			sc01ImgVO = sc01Service.selectChekLstFile(map);
			map = CommonUtil.voToEgovMap(sc01ImgVO);
		}
		String stordFilePath = EgovProperties.getProperty("Globals.wizFileStorePath");
		//File fvo = new File(stordFilePath+serverFile.getFileMask());
		//System.out.println("uFile.isFile() :"+fvo.isFile());

		File file = null;
		FileInputStream fis = null;

		BufferedInputStream in = null;
		ByteArrayOutputStream bStream = null;

		try{
			file = new File(EgovWebUtil.filePathBlackList(stordFilePath + map.get("chekImgPathNm").toString().replace("/", EgovFormBasedFileUtil.SEPERATOR) + map.get("chekImgSaveFileNm")));
		    //System.out.println("aaaaa:::" + stordFilePath + map.get("chekImgPathNm").toString().replace("/", EgovFormBasedFileUtil.SEPERATOR) + map.get("chekImgSaveFileNm"));
		    //System.out.println("bbb:::" + file.isFile());
			fis = new FileInputStream(file);

		    in = new BufferedInputStream(fis);
		    bStream = new ByteArrayOutputStream();

		    int imgByte;
		    while ((imgByte = in.read()) != -1) {
		    	bStream.write(imgByte);
		    }

			String type = "";


			if (sc01ImgVO.getChekImgOgnFileNm() != null && !"".equals(sc01ImgVO.getChekImgOgnFileNm())) {
				String fileExtsn = FilenameUtils.getExtension(sc01ImgVO.getChekImgOgnFileNm());
			    if ("jpg".equals(fileExtsn)) {
				type = "image/jpeg";
			    } else {
			    	type = "image/" + fileExtsn.toLowerCase();
			    }
			    type = "image/" + fileExtsn.toLowerCase();

			} else {
				LOGGER.debug("Image fileType is null.");
			}

			response.setHeader("Content-Type", type);
			response.setContentLength(bStream.size());

			bStream.writeTo(response.getOutputStream());

			response.getOutputStream().flush();
			response.getOutputStream().close();
		}catch(Exception e){

		}finally {
			EgovResourceCloseHelper.close(bStream, in, fis);
		}

	}
	/**
	 * 파일관리 파일리스트조회
	 *
	 * @return List<Sc01ImgVO>
	 * @throws Exception
	 */
	@RequestMapping("sc/selectChekLstFileList.hdwp")
	@ResponseBody
	public List<Sc01ImgVO> selectChekLstFileList(HttpServletRequest request, Model model, Sc01ImgVO sc01ImgVO) {
		List<Sc01ImgVO> list = null;
		try {
			EgovMap map = CommonUtil.voToEgovMap(sc01ImgVO);
			list = sc01Service.selectChekLstFileList(map);

		} catch (Throwable e) {
			e.printStackTrace();
		}
		return list;
	}
	/**
   	 * 체크리스트 신규저장 중복체크
   	 *
   	 * @param Sc01VO
   	 * @return boolean
   	 * @throws Exception
   	 * @retrun boolean
   	 */
   	@RequestMapping(value="sc/sc0101ICheckInsert.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public boolean sc0101ICheckInsert(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.sc0101ICheckInsert(egovMap);
   	}
   	/**
   	 * 체크리스트 insert
   	 *
   	 * @param Sc01VO
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
   	 */
   	@RequestMapping(value="sc/sc0101IInsert.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int sc0101IInsert(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.sc0101IInsert(egovMap);
   	}
   	/**
   	 * 체크리스트 조회
   	 *
   	 * @param Sc01VO
   	 * @return List<Sc01VO>
   	 * @throws Exception
   	 * @retrun List<Sc01VO>
   	 */
   	@RequestMapping(value="sc/selectChekLstList.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public List<Sc01VO> selectChekLstList(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		System.out.println(sc01VO.getBrandTeam());
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.selectChekLstList(egovMap);
   	}

	@RequestMapping("sc/nochdSelectChekLstList.hdwp")
   	@ResponseBody
   	public List<Sc01VO> nochdSelectChekLstList(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.nochdSelectChekLstList(egovMap);
   	}
   	/**
   	 * 체크리스트 점검수행결과 조회
   	 *
   	 * @param Sc01VO
   	 * @return List<Sc01VO>
   	 * @throws Exception
   	 * @retrun List<Sc01VO>
   	 */
   	@RequestMapping(value="sc/selectTbHschk004HList.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public List<Sc01VO> selectTbHschk004HList(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.selectTbHschk004HList(egovMap);
   	}
   	/**
   	 * 체크리스트 점검수행결과 확정 chekObjSeq → 2로 변경
   	 *
   	 * @param Sc01VO
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
   	 */
   	@RequestMapping(value="sc/insertTbHschk008DConfirm.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int insertTbHschk008DConfirm(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.insertTbHschk008DConfirm(egovMap);
   	}
   	/**
   	 * 체크리스트 update
   	 *
   	 * @param Sc01VO
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
   	 */
   	@RequestMapping(value="sc/sc0101IUpdate.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int sc0101IUpdate(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.sc0101IUpdate(egovMap);
   	}
   	/**
   	 * 체크리스트 결재 SAVE
   	 *
   	 * @param Sc01VO
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
   	 */
   	@RequestMapping(value="sc/sc0101IApprSave.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int sc0101IApprSave(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.sc0101IApprSave(egovMap);
   	}
   	/**
	 * 수검자 팝업(브랜드)
	 * @return "/sc/pop/sc0102P"
	 * @exception Exception
	 */
    @RequestMapping(value="sc/sc0102P.hdwp")
    public String sc0102P(HttpServletRequest request, Model model, Sc01VO sc01VO) throws Exception {
    	return "/sc/pop/sc0102P";
    }
    /**
	 * 수검자 팝업(협력사)
	 * @return "/sc/pop/sc0103P"
	 * @exception Exception
	 */
    @RequestMapping(value="sc/sc0103P.hdwp")
    public String sc0103P(HttpServletRequest request, Model model, Sc01VO sc01VO) throws Exception {
    	return "/sc/pop/sc0103P";
    }
    /**
   	 * 사용자들 조회(점명에 따른)
   	 *
   	 * @param Sc01VO
   	 * @return List<Sc01VO>
   	 * @throws Exception
   	 * @retrun List<Sc01VO>
   	 */
   	@RequestMapping("sc/selectChekUserList.hdwp")
   	@ResponseBody
   	public List<Sc01VO> selectChekUserList(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.selectChekUserList(egovMap);
   	}
   	/**
   	 * 사용자들 조회(협력사들)
   	 *
   	 * @param Sc01VO
   	 * @return List<Sc01VO>
   	 * @throws Exception
   	 * @retrun List<Sc01VO>
   	 */
   	@RequestMapping("sc/selectGchekUserList.hdwp")
   	@ResponseBody
   	public List<Sc01VO> selectGchekUserList(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.selectGchekUserList(egovMap);
   	}
   	/**
   	 * 첨부파일 이미지 설명
   	 *
   	 * @param Sc01VO
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
   	 */
   	@RequestMapping(value="sc/saveChekImgExplnDesc.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int saveChekImgExplnDesc(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap map = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.saveChekImgExplnDesc(map);
   	}
   	/**
   	 * 결재 디테일 정보 조회
   	 *
   	 * @param Sc01VO
   	 * @return EgovMap
   	 * @throws Exception
   	 * @retrun EgovMap
   	 */
   	@RequestMapping("sc/selectTbHschkAppr.hdwp")
   	@ResponseBody
   	public EgovMap selectTbHschkAppr(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap map = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.selectTbHschkAppr(map);
   	}
   	/**
   	 * 수정전확정체크
   	 *
   	 * @param Sc01VO
   	 * @return EgovMap
   	 * @throws Exception
   	 * @retrun EgovMap
   	 */
   	@RequestMapping(value="sc/sc0101ICheckCcnfm.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public EgovMap sc0101ICheckCcnfm(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap map = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.sc0101ICheckCcnfm(map);
   	}
   	/**
   	 * 체크리스트 삭제
   	 *
   	 * @param Sc01VO
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
   	 */
   	@RequestMapping("sc/deleteCheckList.hdwp")
   	@ResponseBody
   	public int deleteCheckList(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap map = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.deleteCheckList(map);
   	}

   	//매장점검결과
    @RequestMapping("sc/sc0101T.hdwp")
    public String sc0101T() throws Exception {
        return "/sc/sc0101T";
    }

    //통계
   	@RequestMapping("sc/checkListCount.hdwp")
   	@ResponseBody
   	public List<Sc01VO> checkListCount(HttpServletRequest request, Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.checkListCount(egovMap);
   	}

    //첨부파일 저장
   	@RequestMapping(value="sc/updateFileInfo.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int updateFileInfo(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
   		return sc01Service.updateFileInfo(egovMap);
   	}
}
