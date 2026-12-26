Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256558;
	b=dwQYZmbbs8C3oNPSsgLVIlkE8wZckqkswsfEXZXouv7lvwF7p4beKvv8q47c/TtdcGJQ
	 ugx8zl7LHpPpywEsC+m2x0VLkix34uuuTATWTEetuqxOYIUKdakMwCAsNOLOIFlKkmbMw
	 TY5oS+591Lih2pFKYohly96WaNwMpK/F23X/5KiWY4i72UaVeNX4pkPQCjgX7FsPoQsQm
	 FKBZWQNJQvUQx3r/z1TBrXF0Ty160Vlvbnxvt8VgiqS8X9LqDBL9XrShWvomamdEYjc7v
	 l+mCvlKjPTjFVFTY8hgGazIrYdmC/KHASsSINd02g/+uEJ9UiuwgYTXDYZRJM02cLhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wKPyfQdw/7SBDyGdMYw+dIrnnzrMWUG2WDY79Ox4Yi0=;
	b=4vEaIJhDJCXt5aHy9e44YcYwHb1xo0PK6+kISqsAN5YL+CJbOczcTdkvw35QMuOT5ENn
	 9xy3hif6tQ4c2iCGu0vA213XXwkbweBNN9HjWiHxVjXNUzGmLrMHY2ExwK6R2P66VTSiT
	 UHcdV5xvqrtnf+70bHH4FoTstm3S9e75JhCD91P+E3ZyWywae+UW5Q4lrEncwyzntz49g
	 KhKxNeamwEnrTj2mo/GvvgnUtT25jUhlf3VCUWELFAQ/4bn4HqAtc9C08YJZJnkmQKYio
	 E1pb01YANgoP29wdOvlvAK0GFBSDOEhSqL0w0xptDYrvgnPMVn/7BD0EYWosVbpSztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZsV6fw2Z;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D53606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZsV6fw2Z
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8654be80da9so2797133a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256557; x=1798861357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKPyfQdw/7SBDyGdMYw+dIrnnzrMWUG2WDY79Ox4Yi0=;
        b=ZsV6fw2ZfxP65lTvTxKKpXjJ5NeKKirlROnaU/yDR9dNUHrTm/iTweUfCq/7j1wE/9
         iu7m1wQggyh03aJ4+bfv3thgmWbSWj1SEDlFVe42Cpdj8SlGMTkaE732XJSOnGw5XGyu
         5aPo+foTfY+b0+fY16fzY44xajKWuChL5BNNQkZFSh+t+n1ntp5PivW05HBPvQD8/zpf
         iy4sLEBrC+xhy1zw6usB/A36H+tpD0vDrxcjYibquh2DkkShubOAtWYFXN5dkizhaCn9
         4cSf2A1XCBB0kOFAWmGaVynqFPiLo9dtTVpvV+ItHWanTzMm4usLkyTN4ZA9obnvVOXv
         e8UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256557; x=1798861357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKPyfQdw/7SBDyGdMYw+dIrnnzrMWUG2WDY79Ox4Yi0=;
        b=cBiGVa1EzKmhez7auz4m/2R8gnbq22McSE9/Y3o3PC60AqSM8u/uD6yZCqa1NWjinw
         PC3ZprPNdhsTO9BOWl4MyW3jfr4mYjVQ2YaqtxLCTn+mr5ggWfc3gKUaCv30nNuCNoxl
         GcuQKkS3xPa39ZuF9SUPwrAfmGam0BqkRslCpeXze6qIEMOf/UmLBZh36SjPjwbiIeVV
         RswVFWmqW5kNEHx+IbddH/fhyjCy56ifV5JLBhEp+cE5zgr3wLoSdKAochqyO1gZRy+u
         2h1rnhLeCjCc81cK5P058NfKsRZvglTmiXJUws/C34e2onwyankeJWAHbqu6k9nLZIMe
         zNsA==
X-Gm-Message-State: AB4q+uHqf8mijiEDGy9xPCe0NE9EJ5bdlI7pCe0Yl2FRi/gMWKjKaQUq
	voJHXGxVowcA3NL3fV6Pk1vjNNDF5CLDXjJPvcAHsTst9Ni5TcA+At2XwslrWLFwg+UUwK4yvcV
	6E9eeihQ=
X-Gm-Gg: AZFdTZcRlx6wT5eLT46qmRxmI3KyFxgkg+ypVXVIXVDlYtI1l0OhpWwbOg4NpdoH2H1
	61w0EJ9auAv0ZyRXvMBRLZlWc1PDJxPQGZV3EgVRvak/dMt+ILK+tUgVQL/ooQBGWciZV3jTKLW
	p4maLg/rWT0xqvtx+WJbPN1qMX3lKvnGXeyykehvF8PQnL01lGf/YRdNtK/FO1Zy0goSZNlpKOb
	RUPPK9bGNoN1cD3ggBN/JjRxrdLoRzlacyYn/clxXuvIuDWqEp/dc922HkkD5rvsxvs67Yul9sI
	oioKrwlbF6RmBfnskjQMRsDuEZSHiLaYjd8g9i7Y8OzZ9PZf5FKT9LvzoWRTjq+zlUkYuPuPwJl
	ArOsdAmcWuPWY5QDgWWHMd5JZeHX6DNxz4awf8SkbIoOb+aEWDQRdiLbpWpc34MFbW9TewQzEp5
	oPQEv6daOM0BOz+q4cquI4Ji4iW+3NwmITSX0RmBYpCgyFEiCSDwPBF+XDwKYoGAhNK5IQHqhCB
	uODf0O+daYfuyQRBcYiR8wLOuyLmwCvaZzhhuCH7QNOHVRu2XmB2a1ntwx6+h0JW7PZVUwpqnE3
	QAx6gEnYW1ohyYHHg4KZWqOej32oKaZljmB1TcwiA+B2YBtp0ihcRAhrrR7+WUcq+LrvnMWX6ES
	6O3AWjevaoQpPQkHozrSqPpiC8m9fOPbVBqJwWTJCWg+ivExU6OMbSrhp5g==
X-Received: by 2002:a05:6830:2549:b0:866:64a4:5feb with SMTP id 46e09a7af769-86683fe09b2mr11913890a34.9.1798256557018;
        Fri, 25 Dec 2026 19:42:37 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 01/24] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat, 26 Dec 2026 03:42:08 +0000
Message-ID: <20261226034232.3326424-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit d7b3d59c8d1e1db3ab5461d81f86dbf4f1dae075 upstream.

The io-wq CPU hotplug callbacks set a CPU in wq->cpu_mask when it comes
online and clear it when it goes offline, if the io-wq has a worker at
that time. Since commit 0659e44ce739 ("io_uring/io-wq: apply the current
cpuset to new workers"), that mask is the affinity registered with
IORING_REGISTER_IOWQ_AFF, or all possible CPUs. So CPU hotplug changes
the affinity:

- A CPU that comes online is added to the registered mask. With CPUs
  0-1 registered, after CPU 3 goes offline and online, a new worker has
  Cpus_allowed_list 0-1,3. Suspend to RAM does this to every non-boot
  CPU.

- A CPU that goes offline while the io-wq has a worker, and comes back
  when it has none, is left out of the mask, registered or not.

The callbacks date from when io-wq had one mask per NUMA node, started
from cpumask_of_node(). The mask now starts from cpu_possible_mask and
needs no update on hotplug. Remove the callbacks.

Fixes: 0e03496d1967 ("io-wq: use private CPU mask")
Cc: stable@vger.kernel.org # 6.6.x: 0659e44ce739: io_uring/io-wq: apply the current cpuset to new workers
Cc: stable@vger.kernel.org # v6.4+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104926.1213768-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io-wq.c | 68 ------------------------------------------------
 1 file changed, 68 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9609ae50dbd7..044b20be2bab 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -13,7 +13,6 @@
 #include <linux/percpu.h>
 #include <linux/slab.h>
 #include <linux/rculist_nulls.h>
-#include <linux/cpu.h>
 #include <linux/cpuset.h>
 #include <linux/task_work.h>
 #include <linux/audit.h>
@@ -125,8 +124,6 @@ struct io_wq {
 	atomic_t worker_refs;
 	struct completion worker_done;
 
-	struct hlist_node cpuhp_node;
-
 	struct task_struct *task;
 
 	struct io_wq_acct acct[IO_WQ_ACCT_NR];
@@ -138,8 +135,6 @@ struct io_wq {
 	cpumask_var_t cpu_mask;
 };
 
-static enum cpuhp_state io_wq_online;
-
 struct io_cb_cancel_data {
 	work_cancel_fn *fn;
 	void *data;
@@ -1426,12 +1421,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 	wq->task = get_task_struct(data->task);
 	atomic_set(&wq->worker_refs, 1);
 	init_completion(&wq->worker_done);
-	ret = cpuhp_state_add_instance_nocalls(io_wq_online, &wq->cpuhp_node);
-	if (ret) {
-		put_task_struct(wq->task);
-		goto err;
-	}
-
 	return wq;
 err:
 	io_wq_put_hash(data->hash);
@@ -1549,7 +1538,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1564,49 +1552,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
 	io_wq_destroy(wq);
 }
 
-struct online_data {
-	unsigned int cpu;
-	bool online;
-};
-
-static bool io_wq_worker_affinity(struct io_worker *worker, void *data)
-{
-	struct online_data *od = data;
-
-	if (od->online)
-		cpumask_set_cpu(od->cpu, worker->wq->cpu_mask);
-	else
-		cpumask_clear_cpu(od->cpu, worker->wq->cpu_mask);
-	return false;
-}
-
-static int __io_wq_cpu_online(struct io_wq *wq, unsigned int cpu, bool online)
-{
-	struct online_data od = {
-		.cpu = cpu,
-		.online = online
-	};
-
-	rcu_read_lock();
-	io_wq_for_each_worker(wq, io_wq_worker_affinity, &od);
-	rcu_read_unlock();
-	return 0;
-}
-
-static int io_wq_cpu_online(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, true);
-}
-
-static int io_wq_cpu_offline(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, false);
-}
-
 int io_wq_cpu_affinity(struct io_uring_task *tctx, cpumask_var_t mask)
 {
 	cpumask_var_t allowed_mask;
@@ -1673,16 +1618,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
 	return 0;
 }
-
-static __init int io_wq_init(void)
-{
-	int ret;
-
-	ret = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN, "io-wq/online",
-					io_wq_cpu_online, io_wq_cpu_offline);
-	if (ret < 0)
-		return ret;
-	io_wq_online = ret;
-	return 0;
-}
-subsys_initcall(io_wq_init);
-- 
2.55.0

